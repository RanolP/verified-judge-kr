#!/usr/bin/env python3
"""새 구조(판결문 문장 → 명제 → theorem)의 판결문 대장에서 지표를 산출해 docs/metrics.svg를 생성한다.

이전을 마친 영역(docs/<영역>/ledger_summary.json이 있고 남은 판결이 없는 영역)만 센다.

사용:
  # 기본: docs/metrics_sources.json에 기록된 판례 수 + 로컬 대장으로 생성
  python3 scripts/render_metrics_svg.py

  # GitHub(legalize-kr/precedent-kr) 최신 HEAD에서 판례 수까지 다시 세고 생성
  python3 scripts/render_metrics_svg.py --fetch

  # 로컬 클론에서 판례 수를 다시 세고 생성
  python3 scripts/render_metrics_svg.py --precedent-kr ../precedent-kr
"""
from __future__ import annotations

import argparse
import collections
import datetime
import html
import json
import math
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
SOURCES_JSON = ROOT / "docs" / "metrics_sources.json"
OUT = ROOT / "docs" / "metrics.svg"

PRECEDENT_KR_REPO = "https://github.com/legalize-kr/precedent-kr.git"

# VerifiedJudgeKr/ 아래 폴더 → 표시 분야. 하위 폴더까지 적은 것이 최상위 폴더보다 앞선다.
DIR_TO_GROUP = {
    "NTS": "국세기본·조세소송",
    "Admin": "비세법",
    "Admin/TaxAction": "국세기본·조세소송",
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
    "Property": "비세법",
    "Design": "비세법",
}


def area_group(area: str, manifest: dict) -> str:
    # cit52는 manifest의 areas에 없다.
    lean_dir = "CIT52" if area == "cit52" else manifest["areas"][area]["lean_dir"].split("/", 1)[1]
    top_dir = lean_dir.split("/")[0]
    if top_dir not in DIR_TO_GROUP:
        sys.exit(f"DIR_TO_GROUP에 없는 모듈 디렉터리: {top_dir} ({area})")
    return DIR_TO_GROUP.get(lean_dir, DIR_TO_GROUP[top_dir])


def git_head_short(repo: pathlib.Path) -> str:
    return subprocess.check_output(
        ["git", "-C", str(repo), "rev-parse", "--short", "HEAD"], text=True
    ).strip()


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
            pk_dir = pathlib.Path(td) / "pk"
            subprocess.check_call(
                ["git", "clone", "--depth", "1", "--filter=blob:none", "--no-checkout", "--quiet",
                 PRECEDENT_KR_REPO, str(pk_dir)]
            )
            precedent = count_precedent_kr(pk_dir)
    elif args.precedent_kr:
        precedent = count_precedent_kr(pathlib.Path(args.precedent_kr))
    else:
        if not SOURCES_JSON.exists():
            sys.exit(f"{SOURCES_JSON.relative_to(ROOT)}가 없음. 먼저 --fetch 또는 --precedent-kr로 실행하세요.")
        return json.loads(SOURCES_JSON.read_text(encoding="utf-8"))

    sources = {"measured_at": datetime.date.today().isoformat(), "precedent_kr": precedent}
    SOURCES_JSON.write_text(json.dumps(sources, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return sources


def load_json(path: pathlib.Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def collect_metrics(sources: dict) -> dict:
    manifest = load_json(DOCS / "ledger_areas.json")
    cat_stats: dict[str, list[int]] = collections.defaultdict(lambda: [0, 0])
    cases: dict[str, list[bool]] = collections.defaultdict(list)
    areas = 0
    pure = 0

    for area in ["cit52"] + manifest["order"]:
        summary_path = DOCS / area / "ledger_summary.json"
        if not summary_path.exists():
            continue
        summary = load_json(summary_path)
        if summary["pending_cases"]:
            continue
        areas += 1
        grp = area_group(area, manifest)
        for counts in summary["sets"].values():
            cat_stats[grp][0] += counts.get("proved", 0)
            cat_stats[grp][1] += counts.get("issues", 0)
            pure += counts.get("proved_pure", 0)
        for ledger_path in sorted((DOCS / area / "ledger").glob("*.json")):
            ledger = load_json(ledger_path)
            for issue in ledger["issues"]:
                cases[ledger["case"]].append(issue.get("status") == "proved")

    cats = [
        {"name": name, "ok": ok, "n": n, "pct": 100.0 * ok / n}
        for name, (ok, n) in cat_stats.items()
    ]
    cats.sort(key=lambda r: (-r["pct"], -r["ok"]))

    tot_ok = sum(r["ok"] for r in cats)
    tot_n = sum(r["n"] for r in cats)

    return {
        "areas": areas,
        "total_cases": sources["precedent_kr"]["cases"],
        "cases_used": len(cases),
        "cases_ok": sum(1 for vs in cases.values() if vs and all(vs)),
        "ok": tot_ok,
        "n": tot_n,
        "pct": 100.0 * tot_ok / tot_n,
        "pure": pure,
        "pure_pct": 100.0 * pure / tot_n,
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

    total_cases = m["total_cases"]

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
        f'<desc id="desc">{m["areas"]}개 영역. 쟁점 {m["n"]:,}개 중 {m["ok"]:,}개 증명({m["pct"]:.1f}%), 판단 전제 없이 {m["pure"]:,}개({m["pure_pct"]:.1f}%). 쟁점을 모두 증명한 판결 {m["cases_ok"]:,}건. 사후 검증, 사람 검토 전.</desc>'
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
        f'<text x="34" y="39" class="hero-line num">쟁점 증명 <tspan class="hero-accent">{m["pct"]:.1f}%</tspan> <tspan class="hero-pct">(쟁점 {m["n"]:,}개 중 {m["ok"]:,}개)</tspan></text>'
    )
    parts.append(
        f'<text x="34" y="68" class="hero-line num">판단 전제 없이 <tspan class="hero-strong">{m["pure"]:,}개</tspan> <tspan class="hero-pct">({m["pure_pct"]:.1f}%)</tspan> · 모두 증명한 판결 <tspan class="hero-strong">{m["cases_ok"]:,}건</tspan></text>'
    )
    parts.append(
        f'<text x="34" y="97" class="hero-line num">{m["areas"]}개 영역 · 판결 {m["cases_used"]:,}건 <tspan class="hero-pct">(전체 판례 {total_cases:,}건) · 사후 검증, 사람 검토 전</tspan></text>'
    )

    # Legend
    parts.append('<circle cx="522" cy="35" r="3.5" fill="var(--accent)" />')
    parts.append('<text x="530" y="39" class="leg">증명</text>')
    parts.append('<circle cx="562" cy="35" r="3.5" fill="var(--track)" />')
    parts.append('<text x="570" y="39" class="leg">미증명</text>')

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
        parts.append(f'<text x="{tx}" y="{y + 42}" class="c-sub num">쟁점 {item["n"]:,}개 중 {item["ok"]:,}개 증명</text>')

    parts.append("</svg>\n")
    return "\n".join(parts)


def main() -> None:
    parser = argparse.ArgumentParser(description="판결문 대장에서 docs/metrics.svg 생성")
    parser.add_argument("--fetch", action="store_true", help="precedent-kr 최신 HEAD에서 판례 수 다시 세기")
    parser.add_argument("--precedent-kr", help="로컬 precedent-kr 클론 경로")
    parser.add_argument("--check", action="store_true", help="docs/metrics.svg가 최신 상태인지 검증만 수행(불일치 시 종료코드 1)")
    args = parser.parse_args()

    sources = resolve_sources(args)
    metrics = collect_metrics(sources)
    svg = render_svg(metrics)

    if args.check:
        if not OUT.exists() or OUT.read_text(encoding="utf-8") != svg:
            sys.exit(f"{OUT.relative_to(ROOT)}가 최신 데이터와 다릅니다. `python3 scripts/render_metrics_svg.py`를 실행하세요.")
        print(f"OK: {OUT.relative_to(ROOT)} matches {metrics['areas']} areas")
        return

    OUT.write_text(svg, encoding="utf-8")
    print(
        f"Wrote {OUT.relative_to(ROOT)} ({len(svg):,} bytes) from {metrics['areas']} areas "
        f"[쟁점 {metrics['ok']:,}/{metrics['n']:,} ({metrics['pct']:.1f}%), 판단 전제 없이 {metrics['pure']:,}, "
        f"판결 {metrics['cases_ok']:,}/{metrics['cases_used']:,}]"
    )


if __name__ == "__main__":
    main()
