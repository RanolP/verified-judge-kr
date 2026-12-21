"""legalize-kr 이력에서 소득세법·법인세법 법률의 (공포번호, 공포일자, 시행일자) 표를 만든다.
사용: python3 scripts/pit17/mk_law_dates.py <legalize-kr 경로> > scripts/pit17/law_dates.tsv
tsv_from_extract.py가 판결의 "구 법(… 법률 제N호로 개정되기 전의 것)" 표기를 기준일로 바꿀 때 쓴다.
시행일자는 frontmatter 값(법 전체의 기본 시행일)이다. 조항별 시행일·적용례는 docs/pit17/versions.md.
"""
import subprocess, re, sys
repo = sys.argv[1]
def git(*a):
    return subprocess.run(['git', '-C', repo, *a], capture_output=True, text=True, encoding='utf-8').stdout
print('법령\t공포번호\t공포일자\t시행일자')
for law in ['소득세법', '법인세법']:
    path = f'kr/{law}/법률.md'
    seen = set()
    for c in reversed(git('log', '--format=%H', '--', path).split()):
        t = git('show', f'{c}:{path}')[:600]
        fm = {k: (re.search(rf'^{k}: (.*)$', t, re.M) or [None, ''])[1].strip().strip("'") for k in ['공포일자', '공포번호', '시행일자']}
        if fm['공포번호'] and fm['공포번호'] not in seen:
            seen.add(fm['공포번호'])
            print(law, fm['공포번호'], fm['공포일자'], fm['시행일자'], sep='\t')
