#!/usr/bin/env python3
"""실제 Lean 4 theorem과 legalize-kr/precedent-kr 원본에서 지표를 산출해 docs/metrics.svg를 생성한다.

사용:
  # 기본: docs/metrics_sources.json에 기록된 실측 분모 + 로컬 Lean theorem으로 생성
  python3 scripts/render_metrics_svg.py

  # GitHub(legalize-kr/legalize-kr, legalize-kr/precedent-kr) 최신 HEAD에서 분모까지 재실측 후 생성
  python3 scripts/render_metrics_svg.py --fetch

  # 로컬 클론 경로에서 분모 재실측 후 생성
  python3 scripts/render_metrics_svg.py --legalize-kr ../legalize-kr --precedent-kr ../precedent-kr
"""
from __future__ import annotations

import argparse
import collections
import datetime
import html
import json
import math
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
SCRIPTS = ROOT / "scripts"
VJK = ROOT / "VerifiedJudgeKr"
SOURCES_JSON = ROOT / "docs" / "metrics_sources.json"
OUT = ROOT / "docs" / "metrics.svg"

LEGALIZE_KR_REPO = "https://github.com/legalize-kr/legalize-kr.git"
PRECEDENT_KR_REPO = "https://github.com/legalize-kr/precedent-kr.git"

# VerifiedJudgeKr/<최상위 폴더> → 표시 분야 매핑 (새 도메인 파일은 자동 탐색)
DIR_TO_GROUP = {
    "NTS": "국세기본·조세소송",
    "Admin": "국세기본·조세소송",
    "CIT": "법인세",
    "CIT52": "법인세",
    "PIT": "소득세",
    "Gift": "상속·증여세",
    "VAT": "부가가치세",
    "LocalTax": "지방세",
    "Civil": "비세법",
    "Crim": "비세법",
    "Labor": "비세법",
    "Copyright": "비세법",
}

# 기존 영역과 사건이 겹치거나 사후 검증에 해당하는 파일만 집계에서 제외
EXCLUDED_LEAN_FILES = {
    "VerifiedJudgeKr/CIT52/FullValidation.lean",
    "VerifiedJudgeKr/CIT52/FullHoldout.lean",
    "VerifiedJudgeKr/PIT/OneHouse/Validation.lean",
    "VerifiedJudgeKr/PIT/OneHouse/PostHoldout.lean",
}

THM_RE = re.compile(
    r"^theorem\s+«([^»]+)»\s*:\s*calibrated\s+«([^»]+)»\s*(=|≠)\s*.*:=\s*by\s+decide",
    re.M,
)
ARTICLE_HEADING_RE = re.compile(r"^#+ (제\d+조(?:의\d+)?)", re.M)


def case_of(issue_id: str) -> str:
    if "-" in issue_id:
        base, tail = issue_id.rsplit("-", 1)
        if re.match(r"^\d+[a-z]?$", tail):
            return base
    return issue_id


def git_head_short(repo: pathlib.Path) -> str:
    return subprocess.check_output(
        ["git", "-C", str(repo), "rev-parse", "--short", "HEAD"], text=True
    ).strip()


def count_legalize_kr(repo: pathlib.Path) -> dict:
    kr = repo / "kr"
    if not kr.is_dir():
        sys.exit(f"legalize-kr 경로에 kr/ 디렉터리가 없음: {repo}")
    files = list(kr.rglob("*.md"))
    total_articles = sum(
        len(set(ARTICLE_HEADING_RE.findall(p.read_text(encoding="utf-8")))) for p in files
    )
    return {
        "commit": git_head_short(repo),
        "files": len(files),
        "articles": total_articles,
    }


def count_precedent_kr(repo: pathlib.Path) -> dict:
    out = subprocess.check_output(
        ["git", "-C", str(repo), "-c", "core.quotepath=false", "ls-tree", "-r", "--name-only", "HEAD"],
        text=True,
    )
    md_files = [l for l in out.splitlines() if l.endswith(".md") and l != "README.md"]
    return {
        "commit": git_head_short(repo),
        "cases": len(md_files),
    }


def resolve_sources(args: argparse.Namespace) -> dict:
    if args.fetch:
        with tempfile.TemporaryDirectory(prefix="vjk_metrics_") as td:
            lk_dir = pathlib.Path(td) / "lk"
            pk_dir = pathlib.Path(td) / "pk"
            subprocess.check_call(
                ["git", "clone", "--depth", "1", "--quiet", LEGALIZE_KR_REPO, str(lk_dir)]
            )
            subprocess.check_call(
                [
                    "git",
                    "clone",
                    "--depth",
                    "1",
                    "--filter=blob:none",
                    "--no-checkout",
                    "--quiet",
                    PRECEDENT_KR_REPO,
                    str(pk_dir),
                ]
            )
            sources = {
                "measured_at": datetime.date.today().isoformat(),
                "legalize_kr": count_legalize_kr(lk_dir),
                "precedent_kr": count_precedent_kr(pk_dir),
            }
        SOURCES_JSON.write_text(
            json.dumps(sources, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        return sources

    if args.legalize_kr or args.precedent_kr:
        sources = (
            json.loads(SOURCES_JSON.read_text(encoding="utf-8"))
            if SOURCES_JSON.exists()
            else {"measured_at": datetime.date.today().isoformat()}
        )
        sources["measured_at"] = datetime.date.today().isoformat()
        if args.legalize_kr:
            sources["legalize_kr"] = count_legalize_kr(pathlib.Path(args.legalize_kr))
        if args.precedent_kr:
            sources["precedent_kr"] = count_precedent_kr(pathlib.Path(args.precedent_kr))
        if "legalize_kr" not in sources or "precedent_kr" not in sources:
            sys.exit("--legalize-kr와 --precedent-kr 둘 다 지정하거나 docs/metrics_sources.json이 있어야 함")
        SOURCES_JSON.write_text(
            json.dumps(sources, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        return sources

    if not SOURCES_JSON.exists():
        sys.exit(
            f"{SOURCES_JSON.relative_to(ROOT)}가 없음. 먼저 --fetch 또는 --legalize-kr/--precedent-kr로 실행하세요."
        )
    return json.loads(SOURCES_JSON.read_text(encoding="utf-8"))


def collect_metrics(sources: dict) -> dict:
    sys.path.insert(0, str(SCRIPTS))
    import coverage

    cov_all = len(coverage.verified())

    cat_stats: dict[str, list[int]] = collections.defaultdict(lambda: [0, 0])
    indep_cases: dict[str, list[bool]] = collections.defaultdict(list)
    lean_files_scanned = 0

    for p in sorted(VJK.rglob("*.lean")):
        rel = p.relative_to(ROOT).as_posix()
        if rel in EXCLUDED_LEAN_FILES:
            continue
        stem = p.stem
        if not (stem.endswith("Validation") or stem.endswith("Holdout") or stem.endswith("Transfer")):
            continue
        top_dir = p.relative_to(VJK).parts[0]
        if top_dir not in DIR_TO_GROUP:
            sys.exit(f"DIR_TO_GROUP에 없는 모듈 디렉터리: {top_dir} ({rel})")
        grp = DIR_TO_GROUP[top_dir]
        hits = THM_RE.findall(p.read_text(encoding="utf-8"))
        if not hits:
            continue
        lean_files_scanned += 1
        for _thm_name, issue_id, op in hits:
            ok = op == "="
            cat_stats[grp][1] += 1
            if ok:
                cat_stats[grp][0] += 1
            indep_cases[case_of(issue_id)].append(ok)

    cats = [
        {"name": name, "ok": ok, "n": n, "pct": 100.0 * ok / n}
        for name, (ok, n) in cat_stats.items()
    ]
    cats.sort(key=lambda r: (-r["pct"], -r["ok"]))

    tot_ok = sum(r["ok"] for r in cats)
    tot_n = sum(r["n"] for r in cats)
    cases_ok = sum(1 for vs in indep_cases.values() if all(vs))

    return {
        "lean_files": lean_files_scanned,
        "total_articles": sources["legalize_kr"]["articles"],
        "total_cases": sources["precedent_kr"]["cases"],
        "cases_ok": cases_ok,
        "cov_all": cov_all,
        "indep_ok": tot_ok,
        "indep_n": tot_n,
        "indep_pct": 100.0 * tot_ok / tot_n,
        "cats": cats,
    }


def donut_svg(cx: float, cy: float, r: float, sw: float, pct: float, accent: str = "var(--accent)") -> str:
    circ = 2.0 * math.pi * r
    arc = circ * max(0.0, min(100.0, pct)) / 100.0
    dash = max(0.5, arc) if pct > 0 else 0.0
    return (
        f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r:.1f}" fill="none" stroke="var(--track)" stroke-width="{sw}" />'
        f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r:.1f}" fill="none" stroke="{accent}" stroke-width="{sw}" '
        f'stroke-linecap="round" stroke-dasharray="{dash:.2f} {circ:.2f}" '
        f'transform="rotate(-90 {cx:.1f} {cy:.1f})" />'
    )


def render_svg(m: dict) -> str:
    W = 620
    esc = html.escape

    total_articles = m["total_articles"]
    total_cases = m["total_cases"]
    prec_pct = 100.0 * m["cases_ok"] / total_cases
    art_pct = 100.0 * m["cov_all"] / total_articles

    grid_y0 = 132
    col_w, row_h, col_gap, row_gap = 287, 58, 10, 8
    n_rows = math.ceil(len(m["cats"]) / 2)
    H = grid_y0 + n_rows * row_h + max(0, n_rows - 1) * row_gap + 18

    parts: list[str] = []
    parts.append(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" role="img" aria-labelledby="title desc">'
    )
    parts.append('<title id="title">verified-judge-kr 진행 현황</title>')
    parts.append(
        f'<desc id="desc">조문 {total_articles:,}개 중 {m["cov_all"]}개 구현({art_pct:.2f}%), 판례 {total_cases:,}건 중 {m["cases_ok"]:,}건 통과({prec_pct:.2f}%), 판사 재현율 {m["indep_pct"]:.1f}%.</desc>'
    )
    parts.append(
        """<style>
  :root {
    --bg: #ffffff;
    --surface: #f8fafc;
    --border: #e2e8f0;
    --text: #0f172a;
    --sub: #64748b;
    --track: #e2e8f0;
    --accent: #2563eb;
  }
  @media (prefers-color-scheme: dark) {
    :root {
      --bg: #0d1117;
      --surface: #161b22;
      --border: #30363d;
      --text: #f0f6fc;
      --sub: #8b949e;
      --track: #21262d;
      --accent: #58a6ff;
    }
  }
  text {
    font-family: 'Noto Sans CJK KR', 'Pretendard', 'Apple SD Gothic Neo', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    fill: var(--text);
  }
  .num { font-variant-numeric: tabular-nums; }
  .hero-line { font-size: 15px; font-weight: 500; fill: var(--sub); letter-spacing: -0.02em; }
  .hero-strong { font-size: 18px; font-weight: 800; fill: var(--text); letter-spacing: -0.02em; }
  .hero-accent { font-size: 18px; font-weight: 800; fill: var(--accent); letter-spacing: -0.02em; }
  .hero-pct { font-size: 13.5px; font-weight: 600; fill: var(--sub); }
  .leg { font-size: 10.5px; fill: var(--sub); }
  .c-title { font-size: 12.5px; font-weight: 700; }
  .c-pct { font-size: 10.5px; font-weight: 700; letter-spacing: -0.03em; }
  .c-sub { font-size: 11px; fill: var(--sub); }
</style>"""
    )

    parts.append(
        f'<rect x="0.5" y="0.5" width="{W - 1}" height="{H - 1}" rx="10" fill="var(--bg)" stroke="var(--border)" />'
    )

    # Top Editorial Typography Block
    parts.append('<rect x="20" y="21" width="3.5" height="82" rx="1.75" fill="var(--accent)" />')
    parts.append(
        f'<text x="34" y="39" class="hero-line num">조문 {total_articles:,}개 중 <tspan class="hero-strong">{m["cov_all"]}개</tspan> 구현 <tspan class="hero-pct">({art_pct:.2f}%)</tspan></text>'
    )
    parts.append(
        f'<text x="34" y="68" class="hero-line num">판례 {total_cases:,}건 중 <tspan class="hero-strong">{m["cases_ok"]:,}건</tspan> 통과 <tspan class="hero-pct">({prec_pct:.2f}%)</tspan></text>'
    )
    parts.append(
        f'<text x="34" y="97" class="hero-line num">판사 재현율 <tspan class="hero-accent">{m["indep_pct"]:.1f}%</tspan> <tspan class="hero-pct">(쟁점 {m["indep_n"]:,}개 중 {m["indep_ok"]:,}개 통과)</tspan></text>'
    )

    # Legend
    parts.append('<circle cx="522" cy="93" r="3.5" fill="var(--accent)" />')
    parts.append('<text x="530" y="97" class="leg">일치</text>')
    parts.append('<circle cx="562" cy="93" r="3.5" fill="var(--track)" />')
    parts.append('<text x="570" y="97" class="leg">불일치</text>')

    # Divider
    parts.append('<line x1="18" y1="117" x2="602" y2="117" stroke="var(--border)" />')

    # 2-col Compact Grid
    for idx, item in enumerate(m["cats"]):
        col = idx % 2
        row = idx // 2
        x = 18 + col * (col_w + col_gap)
        y = grid_y0 + row * (row_h + row_gap)

        dcx = x + 34
        dcy = y + row_h / 2
        tx = x + 65

        parts.append(f'<rect x="{x}" y="{y}" width="{col_w}" height="{row_h}" rx="8" fill="var(--surface)" stroke="var(--border)" />')
        parts.append(donut_svg(dcx, dcy, 19, 4.5, item["pct"]))
        parts.append(f'<text x="{dcx:.1f}" y="{dcy + 3.8:.1f}" text-anchor="middle" class="c-pct num">{item["pct"]:.1f}%</text>')
        parts.append(f'<text x="{tx}" y="{y + 24}" class="c-title">{esc(item["name"])}</text>')
        parts.append(f'<text x="{tx}" y="{y + 42}" class="c-sub num">쟁점 {item["n"]:,}개 중 {item["ok"]:,}개 통과</text>')

    parts.append("</svg>\n")
    return "\n".join(parts)


def main() -> None:
    parser = argparse.ArgumentParser(description="실제 Lean theorem과 원본 저장소에서 docs/metrics.svg 생성")
    parser.add_argument("--fetch", action="store_true", help="GitHub의 legalize-kr, precedent-kr 최신 HEAD에서 분모 재실측")
    parser.add_argument("--legalize-kr", help="로컬 legalize-kr 클론 경로")
    parser.add_argument("--precedent-kr", help="로컬 precedent-kr 클론 경로")
    parser.add_argument("--check", action="store_true", help="docs/metrics.svg가 최신 상태인지 검증만 수행(불일치 시 종료코드 1)")
    args = parser.parse_args()

    sources = resolve_sources(args)
    metrics = collect_metrics(sources)
    svg = render_svg(metrics)

    if args.check:
        if not OUT.exists() or OUT.read_text(encoding="utf-8") != svg:
            sys.exit(f"{OUT.relative_to(ROOT)}가 최신 데이터와 다릅니다. `python3 scripts/render_metrics_svg.py`를 실행하세요.")
        print(f"OK: {OUT.relative_to(ROOT)} matches {metrics['lean_files']} Lean files")
        return

    OUT.write_text(svg, encoding="utf-8")
    print(
        f"Wrote {OUT.relative_to(ROOT)} ({len(svg):,} bytes) from {metrics['lean_files']} Lean files "
        f"[조문 {metrics['cov_all']}/{metrics['total_articles']:,}, "
        f"판례 {metrics['cases_ok']:,}/{metrics['total_cases']:,}, "
        f"쟁점 {metrics['indep_ok']:,}/{metrics['indep_n']:,} ({metrics['indep_pct']:.1f}%)]"
    )


if __name__ == "__main__":
    main()
