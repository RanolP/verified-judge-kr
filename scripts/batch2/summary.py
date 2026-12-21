#!/usr/bin/env python3
"""batch2 영역의 scores.json을 모아 표와 합계를 찍는다. 대조(review) 반영 뒤 수치를 쓰고 raw도 함께 적는다."""
import json, os, sys
c = json.load(open('docs/batch2/clusters.json'))
cov = json.load(open('docs/batch2/coverage.json'))
def short(a):
    return a.replace('상속세및증여세법', '상증세법').replace(' 제', ' §').replace('조의', '의').replace('조', '')
tot = {k: [0, 0] for k in ['calibration', 'validation', 'holdout', 'clean']}
rows = []
for d, v in c.items():
    p = f'docs/{d}/scores.json'
    if not os.path.exists(p):
        continue
    s = json.load(open(p))
    dom = json.load(open(f'docs/{d}/domain.json'))
    def cell(part):
        x = s.get(part)
        if not x or not x['calibrated']['issues']:
            return ''
        a, l = x['calibrated'], x['literal']
        t = f"{a['ok']}/{a['issues']} ({l['ok']})"
        tot[part][0] += a['ok']; tot[part][1] += a['issues']
        if part == 'validation':
            t += f", 미개봉 {a['clean_ok']}/{a['clean_issues']}"
            tot['clean'][0] += a['clean_ok']; tot['clean'][1] += a['clean_issues']
        r = x.get('raw_calibrated')
        if r and (r['ok'], r['issues']) != (a['ok'], a['issues']):
            t += f" [대조 전 {r['ok']}/{r['issues']}]"
        return t
    cur = dom['current_articles']
    yes = [short(a) + ('' if a in cov['counted_clean'] else '†') for a in cur if a in cov['counted']]
    no = [short(a) for a in cur if a not in cov['counted']]
    arts = ', '.join(yes) + (('; ' if yes else '') + '(세지 않음: ' + ', '.join(no) + ')' if no else '')
    rows.append(f"| {v['title']} | {arts} | {cell('calibration')} | {cell('validation')} | {cell('holdout')} | [docs/{d}](docs/{d}/README.md) |")
print('\n'.join(rows))
print({k: f'{a}/{b}' for k, (a, b) in tot.items()})
