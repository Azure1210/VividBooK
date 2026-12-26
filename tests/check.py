"""Check the final artifacts, including clickable PDF destinations. Run via make check."""
from pathlib import Path
import re
import subprocess

from pypdf import PdfReader


BUILD = Path("build")
FONTS = {
    "core": "TeXGyreTermesMath",
    "minimal-zh": "TeXGyreTermesMath",
    "minimal-en": "LibertinusMath",
    "VividBook": "TeXGyreTermesMath",
    "custom": "TeXGyrePagellaMath",
    "regression": "LatinModernMath",
}
BIB = {
    "minimal-zh": {"cn1", "en1"},
    "minimal-en": {"cn1", "en1"},
    "custom": {"en1"},
    "VividBook": {"cn1", "cn2", "cn3", "en1", "en2", "en3"},
}


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def check_log(base):
    log = base.with_suffix(".log").read_text(encoding="utf-8", errors="replace")
    problems = re.findall(
        r"^.*(?:Warning:|Error:|Missing character:|Overfull|Underfull|"
        r"duplicate destination|destination with the same identifier).*$", log, re.M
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
    links = set()
    for page in reader.pages:
        if "/Annots" not in page:
            continue
        for annot in page["/Annots"]:
            action = annot.get_object().get("/A")
            if action is None or action.get_object().get("/S") != "/GoTo":
                continue
            target = action.get_object()["/D"]
            require(target in destinations, f"{base} missing target {target}")
            require(reader.get_destination_page_number(destinations[target]) >= 0, target)
            links.add(target)
    require(reader.outline, f"{base} missing PDF outline")
    for key in BIB.get(base.name, ()):
        require(any(link.endswith("@" + key) for link in links), f"{base} citation {key}")
    if base.name.startswith("minimal-"):
        require({"section.1.1", "definition.1.1", "equation.1.1"} <= links, links)
    if base.name == "regression":
        require({"part.1", "chapter.1", "theorem.1.1.1", "lemma.A.1.1"} <= links, links)
    return links


def check_labels(base):
    aux = base.with_suffix(".aux").read_text(encoding="utf-8")
    labels = {
        key: (number, page, target)
        for key, number, page, target in re.findall(
            r"\\newlabel\{([^}]+)\}\{\{([^}]*)\}\{([^}]*)\}\{[^}]*\}\{([^}]*)\}", aux
        )
    }
    if base.name == "regression":
        require(labels["part:first"][2] == "part.1", labels)
        require(labels["ch:first"][2] == "chapter.1", labels)
        require(labels["thm:first"][0] == labels["thm:end"][0] == "1.1.1", labels)
        require(int(labels["thm:first"][1]) < int(labels["thm:end"][1]), labels)
        require(labels["thm:next"][0] == "1.1.2", labels)
        require(labels["thm:reset"][0] == "1.2.1", labels)
        require(labels["lem:last"][0] == "A.1.1", labels)
    if base.name == "VividBook":
        require(labels["ch:rotation"][2] == "chapter.1", labels)
        require(labels["ch:program"][2] == "chapter.2", labels)


def check_pdf(base):
    pdf = base.with_suffix(".pdf")
    reader = PdfReader(pdf)
    lang = "en" if base.name in {"minimal-en", "regression", "custom"} else "zh-CN"
    require(reader.root_object["/Lang"] == lang, pdf)
    width = {"regression": 148, "custom": 176}.get(base.name, 210)
    require(abs(float(reader.pages[0].mediabox.width) * 25.4 / 72 - width) < 0.1, pdf)
    links = check_links(reader, base)
    fonts = subprocess.check_output(["pdffonts", pdf], text=True)
    require(FONTS[base.name] in fonts and re.search(r"Yinshui|Fandol", fonts), fonts)
    require("Type 3" not in fonts, fonts)
    contents = subprocess.check_output(["pdftotext", "-layout", pdf, "-"], text=True)
    pages = [re.sub(r"\s+", "", p) for p in contents.split("\f")]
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
        require(text.count("Inthispart") == 2 and text.count("Inthischapter") == 2, pdf)
        require("Chapter1,Theorem1.1.1" in text and "中文注释" in text, pdf)
    if base.name == "VividBook":
        part, = [p for p in pages if "本部分目录" in p]
        require("第二章" in part and "附录" not in part and "参考文献" not in part, pdf)
        require(text.count("本章目录") == 3 and "坐标不变。" not in text, pdf)
        require(all(pages[:len(reader.pages)]), f"{pdf} empty page")
    print(f"PASS {pdf}  {len(reader.pages)} pages, {len(links)} distinct internal links")


def check_errors():
    # Each failure must come from the expected diagnostic, not a missing package.
    cases = {
        "engine": ("pdflatex", "", "", "requires XeLaTeX or LuaLaTeX"),
        "old": ("xelatex", "lang=cn", "", "Unknown VividBook key 'lang'"),
        "enum": ("xelatex", "language=fr", "", "vividbook/language"),
        "bool": ("xelatex", "boxes=yes", "", "accepts boolean"),
        "nested": ("xelatex", "", r"\VividSetup{chapter={typo=true}}", "vividbook/chapter/typo"),
        "length": ("xelatex", "", r"\VividSetup{layout={margin=99mm}}", "Invalid margin"),
        "spacing": ("xelatex", "", r"\VividSetup{layout={line-spacing=zero}}", "Invalid line-spacing"),
        "load": ("xelatex", "", r"\VividSetup{font=modern}", "during loading"),
        "late": ("xelatex", "", r"\begin{document}\VividSetup{layout={margin=20mm}}", "in the preamble"),
    }
    out = BUILD / "invalid"
    out.mkdir(exist_ok=True)
    for name, (engine, cls, body, expected) in cases.items():
        source = rf"\documentclass[{cls}]{{vividbook}}" + body
        if r"\begin{document}" not in body:
            source += r"\begin{document}"
        result = subprocess.run(
            [engine, "-interaction=nonstopmode", "-halt-on-error", "-no-shell-escape",
             f"-output-directory={out}", f"-jobname={name}", source + r"Test\end{document}"],
            text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        )
        require(result.returncode and expected in result.stdout, result.stdout[-800:])
    print(f"PASS {len(cases)} expected errors")


if __name__ == "__main__":
    for engine_dir in ("xe", "lua"):
        for name in FONTS:
            job = BUILD / engine_dir / name
            check_log(job)
            check_labels(job)
            check_pdf(job)
    check_errors()
