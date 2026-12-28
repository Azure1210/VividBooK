"""Optional maintainer checks. No Python code is called by the document class."""
import os
from pathlib import Path
import re
import subprocess

from pypdf import PdfReader

BUILD = Path("build")
BOOKS = {"VividBook", "VividBook-en"}
JOBS = {
    # language, ISO width or tablet width (mm), expected embedded mathematics
    "core": ("zh-CN", 210, "TeXGyreTermesMath"),
    "minimal-zh": ("zh-CN", 210, "TeXGyreTermesMath"),
    "minimal-en": ("en", 210, "LibertinusMath"),
    "VividBook": ("zh-CN", 210, "TeXGyreTermesMath"),
    "VividBook-en": ("en", 210, "LibertinusMath"),
    "custom": ("en", 176, "TeXGyrePagellaMath"),
    "regression": ("en", 148, "LatinModernMath"),
    "teaching": ("zh-CN", 148, "TeXGyreTermesMath"),
    "boxthemes": ("zh-CN", 210, "TeXGyreTermesMath"),
    "layout": ("en", 162, "LibertinusMath"),
    "source": ("en", 148, "LibertinusMath"),
    "covers": ("zh-CN", 148, "TeXGyreTermesMath"),
    "illustrated": ("zh-CN", 148, "TeXGyreTermesMath"),
}
BIB = {
    "minimal-zh": {"cn1", "en1"},
    "minimal-en": {"cn1", "en1"},
    "custom": {"en1"},
    **{name: {"cn1", "cn2", "cn3", "en1", "en2", "en3", "vivid"} for name in BOOKS},
}


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def check_log(base):
    log = base.with_suffix(".log").read_text(encoding="utf-8", errors="replace")
    problems = re.findall(
        r"^.*(?:Warning:|Error:|Missing character:|Overfull|Underfull|"
        r"duplicate destination|destination with the same identifier|"
        r"warning\s+\(pdf backend\)).*$", log, re.M
    )
    require(not problems, f"{base}.log\n" + "\n".join(problems))
    if base.name in BIB:
        blg = base.with_suffix(".blg").read_text(encoding="utf-8")
        require("This is Biber" in blg and not re.search(r"(WARN|ERROR) -", blg), blg)
        bbl = base.with_suffix(".bbl").read_text(encoding="utf-8")
        entries = set(re.findall(r"\\entry\{([^}]+)\}", bbl))
        require(entries == BIB[base.name], f"{base} bibliography: {entries}")


def check_links(reader, base):
    destinations = reader.named_destinations
    links, urls = set(), set()
    by_page = []
    for page in reader.pages:
        current = set()
        for annot in page.get("/Annots", []):
            action = annot.get_object().get("/A")
            if action is None:
                continue
            action = action.get_object()
            if action.get("/S") == "/URI":
                urls.add(action["/URI"])
            if action.get("/S") == "/GoTo":
                target = action["/D"]
                require(target in destinations, f"{base} missing target {target}")
                require(reader.get_destination_page_number(destinations[target]) >= 0, target)
                current.add(target)
        links.update(current)
        by_page.append(current)
    require(reader.outline, f"{base} missing PDF outline")
    for key in BIB.get(base.name, ()):
        require(any(link.endswith("@" + key) for link in links), f"{base} citation {key}")
    if base.name.startswith("minimal-"):
        require({"section.1.1", "vividdefinition.1.1", "equation.1.1"} <= links, links)
    if base.name == "regression":
        require({"part.1", "chapter.1", "vividtheorem.1.1.1", "vividlemma.A.1.1"} <= links, links)
    if base.name == "boxthemes":
        for n, physical in enumerate((6, 7, 8), 1):
            target = f"vividtheorem.7.{n}"
            require(target in links, (base, target))
            require(reader.get_destination_page_number(destinations[target]) == physical, (base, target))
    if base.name in BOOKS:
        require("https://doi.org/10.1108/CFRI-06-2017-0156" in urls, urls)
        require("https://github.com/Azure1210/VividBooK" in urls, urls)
        require("https://github.com/Azure1210/VividBooK/pull/5" in urls, urls)
        require({"equation.4.1", "vividtheorem.4.2", "vividdefinition.4.1"} <= links, links)
        require(any(t.startswith("figure.caption.") for t in by_page[1]), by_page[1])
        require(any(t.startswith("table.caption.") for t in by_page[1]), by_page[1])
        # Classic part pages list chapters and all their sections, with no
        # entries from adjacent parts, the appendix or the bibliography.
        for page_num, chapters in ((4, range(1, 4)), (10, range(4, 8))):
            expected = {f"chapter.{n}" for n in chapters}
            expected.update(f"section.{n}.{s}" for n in chapters
                            for s in range(1, 4 if n == 1 else 3))
            require(by_page[page_num] == expected, (base, page_num, by_page[page_num]))
        require({"part.1", "part.2", "appendix.A"} <= by_page[3], by_page[3])
        for n, physical in enumerate((5, 7, 9, 11, 13, 15, 17), 1):
            target = destinations[f"chapter.{n}"]
            require(reader.get_destination_page_number(target) == physical, (base, n))
        roots = [reader.get_destination_page_number(d) for d in reader.outline if not isinstance(d, list)]
        require(roots == [1, 2, 3, 4, 10, 18, 20], (base, roots))
        page_targets = [d for n, d in destinations.items() if n.startswith("page.")]
        require({reader.get_destination_page_number(d) for d in page_targets} == set(range(1, 21)), base)
    if base.name == "illustrated":
        require({"chapter.1", "vividtheorem.1.1"} <= by_page[4], by_page)
    if base.name in BOOKS | {"layout", "regression", "illustrated"}:
        toc = base.with_suffix(".toc").read_text(encoding="utf-8")
        folios = reader.page_labels
        for number, target in re.findall(r"\}\{(\w+)\}\{([^{}]+)\}%$", toc, re.M):
            require(target in links, (base, target))
            physical = reader.get_destination_page_number(destinations[target])
            require(folios[physical] == number, (base, target, folios[physical], number))
    return links


def check_labels(base):
    aux = base.with_suffix(".aux").read_text(encoding="utf-8")
    labels = {
        key: (number, page, target)
        for key, number, page, target in re.findall(
            r"\\newlabel\{([^}]+)\}\{\{([^}]*)\}\{([^}]*)\}\{.*?\}\{([^{}]*)\}\{\}\}", aux
        )
    }
    if base.name == "regression":
        require(labels["part:first"] == ("I", "1", "part.1"), labels)
        require(labels["ch:first"][2] == "chapter.1", labels)
        require(labels["thm:first"][0] == labels["thm:end"][0] == "1.1.1", labels)
        require(labels["thm:first"][2] == labels["thm:end"][2], labels)
        require(int(labels["thm:end"][1]) - int(labels["thm:first"][1]) == 2, labels)
        require(labels["thm:next"][0] == "1.1.2", labels)
        require(labels["thm:reset"][0] == labels["ex:one"][0] == "1.2.1", labels)
        require(labels["lem:last"][0] == "A.1.1", labels)
    if base.name == "teaching":
        require(labels["thm:begin"] == ("1.1", "1", "vividtheorem.1.1"), labels)
        require(labels["thm:finish"][:2] == ("1.1", "2"), labels)
        require(labels["lem:new"][0] == "1.2" and labels["def:new"][0] == "1.3", labels)
        require(labels["proof:new"][0] == "1.4" and labels["prop:new"][0] == "2.1", labels)
    if base.name == "boxthemes":
        for key, number, page in (("start", 1, 7), ("end", 1, 8), ("next", 2, 8),
                                  ("stars", 3, 9), ("stars-end", 3, 10)):
            expected = (f"7.{number}", str(page), f"vividtheorem.7.{number}")
            require(labels[f"thm:{key}"] == expected, (base, labels))
    if base.name in BOOKS:
        require(labels["ch:rotation"][2] == "chapter.4", labels)
        require(labels["ch:program"][2] == "chapter.6", labels)
        require(labels["def:rotation"][0] == "4.1" and labels["thm:norm"][0] == "4.2", labels)
        require(labels["part:science"][1:] == ("7", "part.2"), labels)


def check_artwork(pdf):
    # Compare only picture areas. Titles and body text may vary by edition.
    def crop(path, page, fraction):
        data = subprocess.check_output([
            "pdftoppm", "-f", str(page), "-l", str(page), "-singlefile",
            "-scale-to", "470", path,
        ]).split(b"\n", 3)[3]
        return data[:int(len(data) * fraction)]

    for old, new, height in [(1, 1, .55), (4, 4, .23), (5, 5, .22),
                             (6, 6, .24), (31, 19, .23)]:
        reference = crop("docs/pdf/VividBook-v6.pdf", old, height)
        actual = crop(pdf, new, height)
        require(len(reference) == len(actual) > 0, (pdf, new))
        error = sum(abs(a - b) for a, b in zip(reference, actual)) / len(actual)
        require(error < 12, f"{pdf} artwork on page {new}, mean channel error {error:.2f}")


def check_pdf(base):
    pdf = base.with_suffix(".pdf")
    reader = PdfReader(pdf)
    lang, width, math = JOBS[base.name]
    require(reader.root_object["/Lang"] == lang, pdf)
    height = {148: 210, 162: 216, 176: 250, 210: 297}[width]
    for page in reader.pages:
        require(abs(float(page.mediabox.width) * 25.4 / 72 - width) < 0.1, pdf)
        require(abs(float(page.mediabox.height) * 25.4 / 72 - height) < 0.1, pdf)
    links = check_links(reader, base)
    fonts = subprocess.check_output(["pdffonts", pdf], encoding="utf-8")
    require(math in fonts and re.search(r"Yinshui|Fandol", fonts), fonts)
    require("Type 3" not in fonts, fonts)
    contents = subprocess.check_output(["pdftotext", "-layout", pdf, "-"], encoding="utf-8")
    pages = [re.sub(r"\s+", "", p) for p in contents.split("\f")[:len(reader.pages)]]
    text = "".join(pages)
    require("??" not in text, pdf)
    if base.name == "core":
        require(all(symbol in text for symbol in "𝐀𝜶𝛽ℱℒℝℂ∑∏∫∬∮"), text)
    if base.name.startswith("minimal-"):
        heading = "Bibliography" if lang == "en" else "参考文献"
        require(heading in text and "方军雄" in text and "QUADRINI" in text.upper(), pdf)
        require("欧氏范数" in text and "(1.1)" in text, pdf)
    if base.name == "regression":
        require("VISIBLEANSWER" in text and "HIDDENANSWER" not in text, pdf)
        require(text.count("Contents") == 3 and text.count("Inthischapter") == 2, pdf)
        require("Chapter1,Theorem1.1.1" in text and "中文注释" in text, pdf)
    if base.name == "layout":
        blanks = {n for n, p in enumerate(pages, 1) if not p}
        require(blanks == {2, 6, 12, 14, 16, 18}, (pdf, blanks))
        require("Experiment26" in pages[2] and "Anotherpart" in pages[3], pdf)
        require("Thegeometryofmotion" in pages[4] and "Anotherpart" not in pages[4], pdf)
        require("Supplement" not in pages[12] and "Textonly" in text, pdf)
        require("SectionA.1" in pages[16], pdf)
    if base.name == "teaching":
        require(all(t in text for t in ("盒内脚注", "嵌套", "见第1章", "引理1.2", "证明1.4", "命题2.1")), pdf)
    if base.name == "boxthemes":
        require(len(pages) == 10 and "FontAwesome" not in fonts, pdf)
        for n, name in enumerate(("经典彩签", "现代卡片", "教辅讲义", "典雅花饰", "学术极简"), 1):
            expected = (name, f"定理{n}.1", f"定义{n}.1", f"例题{n}.1", f"练习{n}.1",
                        "首尾两项之和", "笔记", "小结", "提示", "注意", "再想一步")
            require(all(t in pages[n - 1] for t in expected), (pdf, n))
        for heading in ("从有限等差数列", "相邻两项之差", "连续奇数的和"):
            require(text.count(heading) == 1, (pdf, heading))
        require("回看定理7.1" in pages[7] and "再看定理7.2" in pages[7], pdf)
        require("由定理7.3" in pages[9], pdf)
    if base.name == "covers":
        require(len(pages) == 5 and all("出版工作室" in p for p in pages[:3]), pdf)
        require(pages[3] == "简明版", pdf)
    if base.name == "illustrated":
        require(len(pages) == 6 and not pages[1], pdf)
        require("本章的第一段文字" in pages[3] and "平方和" in pages[3], pdf)
        require("无编号的结语" in pages[5] and "本章目录" not in pages[5], pdf)
    if base.name == "source":
        require("Verbatiminputexecuted" in text and "中文注释" in text, pdf)
        require("STARTLIST" in pages[1] and "ENDLIST" in pages[2], pdf)
        require("43#ENDLIST" in pages[2], pdf)
    if base.name in BOOKS:
        require(len(pages) == 21 and all(pages), pdf)
        check_artwork(pdf)
        names = ("部分目录", "本章目录", "参考文献", "这是二阶单位矩阵") if lang == "zh-CN" else (
            "Contents", "Inthischapter", "Bibliography", "Itistheidentitymatrixofordertwo")
        require(all(names[0] in pages[n] for n in (4, 10)), pdf)
        require(text.count(names[1]) == 6, pdf)
        require("BringingColortoKnowledge" in pages[0] and "Azure1210" in pages[0], pdf)
        require("VividBook" in pages[5], pdf)
        require(names[2] in pages[-1] and names[3] not in text, pdf)
        require("10.1108/CFRI-06-2017-0156" in pages[-1], pdf)
    print(f"PASS {pdf}  {len(reader.pages)} pages, {len(links)} distinct internal links")


def check_errors():
    # Each failure must come from the expected diagnostic, not a missing package.
    cases = {
        "engine": ("pdflatex", "", "", "requires XeLaTeX or LuaLaTeX"),
        "old": ("xelatex", "lang=cn", "", "Unknown VividBook key 'lang'"),
        "enum": ("xelatex", "language=fr", "", "vividbook/language"),
        "theme": ("xelatex", "theme=ultra", "", "vividbook/theme"),
        "box-theme": ("xelatex", "box-theme=azure", "", "vividbook/box-theme"),
        "box-role": ("xelatex", "", r"\VividSetup{box-style={theorem=tab}}", "vividbook/box-style/theorem"),
        "box-style": ("xelatex", "", r"\VividSetup{box-style={statement=bogus}}", "vividbook/box-style/statement"),
        "binding": ("xelatex", "", r"\VividSetup{layout={binding=-5mm}}", "Invalid page geometry"),
        "art": ("xelatex", "", r"\VividSetup{design={chapter-height=.95}}", "Invalid illustration height"),
        "language": ("xelatex", "code", r"\begin{document}\begin{codeblock}[language=unknown]", "vividbook/source/language"),
        "counter": ("xelatex", "counters=custom", "", "vividbook/counters"),
        "label": ("xelatex", "", r"\begin{document}\begin{lemma*}[label=bad]", "needs a numbered statement"),
        "bool": ("xelatex", "boxes=yes", "", "accepts boolean"),
        "nested": ("xelatex", "", r"\VividSetup{chapter={typo=true}}", "vividbook/chapter/typo"),
        "length": ("xelatex", "", r"\VividSetup{layout={margin=99mm}}", "Invalid margin"),
        "spacing": ("xelatex", "", r"\VividSetup{layout={line-spacing=zero}}", "Invalid line-spacing"),
        "load": ("xelatex", "", r"\VividSetup{font=modern}", "during loading"),
        "late": ("xelatex", "", r"\begin{document}\VividSetup{layout={margin=20mm}}", "in the preamble"),
    }
    # Direct engine calls skip the root latexmkrc.
    env = os.environ.copy()
    env["TEXINPUTS"] = "./template" + os.pathsep + env.get("TEXINPUTS", "")
    out = BUILD / "invalid"
    out.mkdir(exist_ok=True)
    for name, (engine, cls, body, expected) in cases.items():
        source = rf"\documentclass[{cls}]{{vividbook}}" + body
        if r"\begin{document}" not in body:
            source += r"\begin{document}"
        result = subprocess.run(
            [engine, "-interaction=nonstopmode", "-halt-on-error", "-no-shell-escape",
             f"-output-directory={out}", f"-jobname={name}", source + r"Test\end{document}"],
            env=env, encoding="utf-8", errors="replace", stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        )
        require(result.returncode and expected in result.stdout, result.stdout[-800:])
    print(f"PASS {len(cases)} expected errors")


if __name__ == "__main__":
    for engine_dir in ("xe", "lua"):
        for name in JOBS:
            job = BUILD / engine_dir / name
            check_log(job)
            check_labels(job)
            check_pdf(job)
    check_errors()
