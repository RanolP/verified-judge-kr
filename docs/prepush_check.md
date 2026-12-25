# main에 올리기 전 점검

대상: 통합본 `d7911d5e`(병합 커밋 `HEAD`), 비교 `git diff origin/main...d7911d5e`. `origin/main`은 `8bf971d7`이고 병합 기준과 같다.
변경 규모: 파일 5,952개(추가 2,615, 삭제 590, 수정 2,747). 읽기만 했고 다른 파일은 고치지 않았다.

## 요약

| 항목 | 결과 | 막음 | 권장 |
|---|---|---:|---:|
| 1. 비밀 값·개인 정보·경로·세션 id | 비밀 값 0, 이메일 0. 이 맥의 절대 경로 21줄, 작업 id 있음 | 1 | 1 |
| 2. 임시 산출물·큰 파일 | 새 컴파일 로그 1개. 가장 큰 파일 576KB | 0 | 1 |
| 3. 지운 파일을 가리키는 곳 | CI·lakefile·import는 정상. 동작하지 않는 스크립트·명령 있음 | 0 | 2 |
| 4. 수와 주장 | 새 구조의 수는 모두 일치. 낡은 "남은 일" 1곳 | 0 | 2 |
| 5. 레포 내부 링크 | 깨진 것으로 잡힌 4곳은 링크가 아닌 본문 표기 | 0 | 0 |

## 발견

### 막음

1. **이 맥의 절대 경로(사용자 계정 이름 포함)가 새 문서에 있다.** 올린 뒤에는 이력에 남는다. `source "<이 맥의 경로>/cache/vjk/env.sh"` 줄을 `source <env.sh>`처럼 바꾼다.
   - `docs/opposite_check_new_a.md`: 114, 210, 251, 292, 341, 425, 557, 606, 659, 704
   - `docs/opposite_check_new_b.md`: 132, 174, 236, 308, 359, 436, 616, 643, 674, 704, 731
   - 파일만 고쳐 커밋을 더하면 앞선 커밋에는 경로가 남는다. 이력에서도 빼려면 합칠 때 squash하거나 이력을 고쳐야 한다(사람이 정할 것).

### 권장

2. **작업 id와 도구 이름**: `ct_xxxxxxxx` 형식 id와 `rhobot`이 문서 57개 파일에 있다(예: `docs/cit19/review_notes.md:357`, `docs/cit40/hidden_assessment_review.md:1`). 비밀 값은 아니다. 커밋 메시지의 `Rhobot-Task` 줄도 1,176개다(커밋 메시지에 절대 경로는 0).
3. **컴파일 로그가 새로 추적된다**: `docs/nts14/review_compile.log:1`(108줄, 가리키는 곳 없음). 지운다.
4. **`scripts/batch2/count_articles.py:60`** 이 지운 `scripts/<영역>/*.tsv`를 읽는다. 파일이 없으면 조용히 빈 집합이 되어 `0 articles counted`를 내고 90행에서 `docs/batch2/coverage.json`(지금 46/33개)을 **빈 결과로 덮어쓴다**. 종료 코드는 0이다. `docs/results.md`의 커버리지 설명이 이 스크립트를 근거로 든다. 지우거나, TSV가 없으면 실패하게 고친다. 같은 TSV에 기대는 `scripts/batch2/`의 다른 스크립트는 실행해 보지 않았다.
5. **`docs/results.md:162`, `:163`의 명령이 동작하지 않는다.** 162행의 `scripts/<영역>/*.tsv`와 `gen.sh`는 지웠고 `scripts/cit52_cases.py`는 `origin/main`에도 없다. 163행의 `--legalize-kr`는 `render_metrics_svg.py`에 없는 옵션이다(`--help`: `--fetch`, `--precedent-kr`, `--check`).
6. **`docs/handoff.md:17`이 끝난 일을 남은 일로 적는다.** "아직 합치지 않은 브랜치: nts14 고치기, … 하급심 보강·숨은 평가 고치기"는 08:17에 쓴 줄이고, 그 뒤 통합에 nts14 수정(`dd9ffa28`), 하급심 보강(`5436989d` 등), 숨은 평가 수정(`08104372`, `55d8e1d5` 등)이 들어왔다. 브랜치별로 빠짐없이 들어왔는지는 확인하지 않았다.
7. **`README.md`는 규칙이 법원과 반대 결론을 내는 쟁점이 남아 있다는 말이 없다**(예: `docs/unproved_review_vat17.md:10`). 적힌 수가 틀린 것은 아니다.

### 그대로 둬도 됨

- `scripts/ledger/__pycache__/*.pyc` 2개와 `scripts/ledger/land.sh:16`·`area_workflow.js:13`·`docs/batch2/prompt_b.md`의 `/home/user`, `/tmp/claude-0/...` 경로: `origin/main`에 있거나 다른 기계의 경로다. `land.sh`는 push까지 하므로 그대로 실행하면 안 된다.
- `docs/{inh60,lease3,nts26,gift35,gift44}/rules.json`의 `/home/user/legalize-kr/...` 조문 경로: 이 맥의 경로는 아니지만 다른 곳에서는 열리지 않는다.
- `VerifiedJudgeKr/Admin/TaxAction/Rules.lean:16`, `VerifiedJudgeKr/VAT/ZeroRate/Rules.lean:9`: 주석이 지운 옛 모듈을 "옛" 파일로 부른다.
- 영역 README·`rules_notes.md`·`tsv_review_2026-12-21.md`·`docs/ledger_areas.json`의 지운 경로: 지웠다고 밝힌 기록이거나 옛 파일 목록이다.
- 링크 검사가 잡은 4곳(`docs/cit67/versions.md:51`, `docs/contested_exceptions_main_rest.md:200`, `docs/nts15/review_notes.md:49`, `:86`): `[…](…)` 꼴의 본문 표기다. 화면에서는 깨진 링크로 보인다.
- `README.md`의 "판례마다 … 모델(`consistent`)": 전제가 하나도 없는 사건 파일에는 모델이 없다. 전제가 있는 블록에서 빠진 것은 0이다.

## 확인해서 맞은 것

- 대장 4,752쟁점, 증명 1,827, 판단 전제 없이 874, 받은 판단 전제 1,371, 요건 일부 637, 미증명 2,925: `README.md` 표와 세트별로 일치.
- `summary.py --write`(61개 영역)와 `progress.py`를 임시 사본에서 돌린 결과가 추적 파일과 같다(차이 0). `ledger_progress.md`, `ledger_summary.json`, `Cases.lean`이 최신이다. `render_metrics_svg.py --check` 종료 0.
- `results.md`의 옛 구조 영역 표 61행 합계가 요약 표와 같다(보정 1,775/1,890, 검증 934/1,138, hold-out 1,358/1,662). 옛 TSV를 지워 옛 수치를 다시 채점할 수는 없다.
- `coverage.py`: 검증 127조문(세법 101, 법률 19), 모은 조문 460. 전체 조문 수는 208,620으로 문서의 208,594와 다른데, 문서는 `legalize-kr` `0698adc`를 적고 있고 로컬 사본이 그 커밋인지는 확인하지 않았다.
- 대장 3,966개를 `build.py`로 다시 생성(원문 저장소 대조 포함): 실패 0, 추적 파일과 차이 0.
- 대장 `issue`의 증명 상태와 Lean `holding`: 4,752건 불일치 0. `#assert_no_extra_axioms` 없는 theorem 0.
- Lean 모듈 4,090개의 `import` 누락 0, 루트에서 닿지 않는 파일 0. `.github/workflows/lean.yml`은 `lean-action` 빌드 하나뿐이고 지운 경로를 부르지 않는다. Makefile류는 없다.
- `handoff.md`의 copyright "사람이 정할 16항목", "38개 영역": 개수 일치.

## 안 한 검사

- 전체 `lake build`와 CI 실행. 올린 뒤 CI가 통과하는지, 걸리는 시간은 모른다.
- 명제·법리가 원문 뜻과 맞는지(이번 범위는 수와 문구 대조).
- 규칙이 법원과 반대 결론을 내는 쟁점의 전체 집계.
- 네 문서 밖의 영역 README·검토 문서에 적힌 수.
- 외부 URL 링크, 커밋 메시지 본문 전체의 비밀 값(경로·세션 URL만 검색).
- 비밀 값 검색은 알려진 토큰 형식과 `key=값` 꼴의 정규식이다. 이 형식이 아닌 값은 잡지 못한다.
- 삭제된 파일의 내용과 이미 `origin/main`에 있고 바뀌지 않은 파일은 1번 검색에서 뺐다.

## 다시 돌리는 명령

저장소 루트에서 실행한다. 고침을 합친 뒤에는 `TIP=HEAD`로 둔다. `build.py` 재생성과 `coverage.py`에는 `PRECEDENT_KR`, `LEGALIZE_KR`가 필요하다(`env.sh`).
아래 스크립트는 `$T`에 저장해 쓴다. 이 문서에는 검색 패턴 문자열이 있어 1번 검색에 스스로 걸릴 수 있다.

```sh
export TIP=HEAD PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d "${TMPDIR:-/tmp}/vjk.XXXXXX")   # 스크립트를 두는 곳
# 1. 비밀 값·이메일·경로·세션 id
python3 -I $T/scan.py origin/main $TIP
git log --format=%B origin/main..$TIP | grep -cE '/[U]sers/|Claude-Session|claude\.ai/code/session'
git log --format=%B origin/main..$TIP | grep -cE '^Rhobot-Task'
# 2. 큰 파일 20개, 산출물
git ls-tree -r -l $TIP | awk '{split($0,a,"\t"); split(a[1],b," "); print b[4] "\t" a[2]}' | sort -rn | head -20
git ls-tree -r --name-only $TIP | grep -E '__pycache__|\.pyc$|\.olean$|\.ilean$|\.trace$|(^|/)\.lake/|\.log$|\.out$|\.tmp$|\.bak$|\.orig$|\.DS_Store|(^|/)\.env'
# 3. 지운 파일 참조, import
python3 -I $T/refs.py origin/main $TIP
# 4. 수
python3 -I $T/counts.py
W=$(mktemp -d "${TMPDIR:-/tmp}/vjk.XXXXXX"); O=$(mktemp -d "${TMPDIR:-/tmp}/vjk.XXXXXX")
: "${W:?임시 폴더를 만들지 못함}" "${O:?}"   # 비어 있으면 여기서 멈춘다
git archive $TIP | tar -x -C $W; git archive $TIP | tar -x -C $O
(cd "${W:?}" && for d in docs/*/; do a=$(basename $d); [ -f $d/rules.json ] && [ -d $d/ledger ] && python3 scripts/ledger/summary.py $a --write >/dev/null; done
 python3 scripts/ledger/progress.py && python3 scripts/render_metrics_svg.py --check)
(cd "${W:?}" && for f in docs/*/ledger/*.json; do a=${f#docs/}; a=${a%%/*}; c=$(basename "$f" .json); python3 scripts/ledger/build.py "$a" "$c" >/dev/null || echo "FAIL $a $c"; done)
diff -rq $O $W
(cd "${W:?}" && python3 scripts/coverage.py "$LEGALIZE_KR")
(cd "${W:?}" && python3 scripts/batch2/count_articles.py "$PRECEDENT_KR/세무/대법원" | tail -1)   # 사본에서만 실행(파일을 덮어쓴다)
python3 scripts/render_metrics_svg.py --help
# 5. 링크
python3 -I $T/links.py $TIP
```

### 결과와 종료 코드 (`d7911d5e`)

| 명령 | 결과 | 종료 |
|---|---|---:|
| `scan.py origin/main d7911d5e` | 추가·수정 5,362개: secret 0, email 0, path 28(5개 파일), session 150(57개 파일) | 0 |
| 커밋 메시지 `grep -c` 두 개 | 0 / 1,176 | 1 / 0 |
| 큰 파일 | 1위 `docs/cit52/review_extract.json` 575,605B, 2위 `docs/pit96/holdout_extract.json` 558,000B. 전체 9,706개 100MB | 0 |
| 산출물 `grep` | `review_compile.log`, `.pyc` 2개 | 0 |
| `refs.py` | 지운 파일 590, 사라진 폴더 38, 참조 566곳(69개 파일), import 누락 0 | 0 |
| `summary.py`·`progress.py`·`--check` | 차이 0, `OK: docs/metrics.svg matches 61 areas` | 0 |
| `build.py` 3,966건 (4개 동시) | 실패 0, `diff -rq` 출력 없음 | 0 |
| `coverage.py` | 127 / 101 / 19 / 460 | 0 |
| `count_articles.py` | `0 articles counted` (추적 파일은 46/33) | 0 |
| `links.py` | md 464개, 내부 링크 123, 깨짐 4 | 0 |

### 스크립트

#### scan.py

```python
import subprocess,re,sys,collections
base,tip=sys.argv[1],sys.argv[2]
def git(*a): return subprocess.run(['git',*a],capture_output=True,check=True).stdout
mb=git('merge-base',base,tip).decode().strip()
files=[p.decode() for p in git('diff','--no-renames','--diff-filter=AM','--name-only','-z',mb,tip).split(b'\0') if p]
pats={
 'secret':r'ghp_[A-Za-z0-9]{30,}|gho_[A-Za-z0-9]{30,}|github_pat_\w{30,}|\bsk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|xox[baprs]-[0-9A-Za-z-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY|Bearer [A-Za-z0-9._-]{20,}|(?i:api[_-]?key|access[_-]?token|secret|passwd|password)["\']?\s*[=:]\s*["\'][^"\'\s]{8,}|[?&]OC=[A-Za-z0-9._-]+',
 'email':r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}',
 'path':r'(?:/[U]sers/|/[p]rivate/|(?<![\w$}])/tmp/|/home/[a-z])[^\s"\'`)]*',
 'session':r'\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b|\bct_[0-9a-f]{8}\b|vjk\.[A-Za-z0-9]{6}\b|claude-501|Claude-Session|claude\.ai/code/session|session_[A-Za-z0-9]{16,}|[Rr]hobot',
}
R={k:re.compile(v.encode()) for k,v in pats.items()}
p=subprocess.Popen(['git','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
hits=collections.defaultdict(list)
for f in files:
    p.stdin.write(f'{tip}:{f}\n'.encode()); p.stdin.flush()
    n=int(p.stdout.readline().split()[2]); data=p.stdout.read(n); p.stdout.read(1)
    for k,r in R.items():
        for m in r.finditer(data):
            line=data.count(b'\n',0,m.start())+1
            hits[k].append((f,line,m.group().decode('utf-8','replace')))
print('scanned',len(files))
for k in pats:
    h=hits[k]; print('==',k,len(h),'hits in',len({x[0] for x in h}),'files')
    if k=='secret':
        for f,l,_ in h[:40]: print(f'  {f}:{l}')
    else:
        by=collections.defaultdict(list)
        for f,l,s in h: by[s[:90]].append(f'{f}:{l}')
        for s,v in sorted(by.items(),key=lambda x:-len(x[1]))[:25]: print(f'  [{len(v)}] {s!r}  e.g. {v[:3]}')
        print('  distinct',len(by))
```

#### refs.py

```python
import subprocess,re,sys,collections,os,posixpath
base,tip=sys.argv[1],sys.argv[2]
def git(*a): return subprocess.run(['git',*a],capture_output=True,check=True).stdout
def names(*a): return [p.decode() for p in git(*a,'-z').split(b'\0') if p]
dele=names('diff','--no-renames','--diff-filter=D','--name-only',f'{base}...{tip}')
tree=names('ls-tree','-r','--name-only',tip)
tset=set(tree)
dirs={posixpath.dirname(f) for f in tree}
alld=set()
for f in tree:
    d=posixpath.dirname(f)
    while d: alld.add(d); d=posixpath.dirname(d)
gone=set()
for f in dele:
    d=posixpath.dirname(f)
    while d and d not in alld: gone.add(d); d=posixpath.dirname(d)
pats={}
for f in dele:
    pats[f]=f
    if f.endswith('.lean'): pats[f[:-5].replace('/','.')]=f
for d in gone:
    pats[d]=d+'/'
    if d.startswith('VerifiedJudgeKr'): pats[d.replace('/','.')]=d+'/'
print('deleted',len(dele),'gone dirs',len(gone))
tok=re.compile(r'[A-Za-z0-9_./\-가-힣]+')
def look(t):
    t=t.strip('.').removeprefix('./')
    if t in pats: return t
    if t.rstrip('/') in pats: return t.rstrip('/')
    parts=t.split('/')
    for k in range(len(parts)-1,0,-1):
        d='/'.join(parts[:k])
        if d in gone: return d
    return None
p=subprocess.Popen(['git','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
hits=[]
for f in tree:
    p.stdin.write(f'{tip}:{f}\n'.encode()); p.stdin.flush()
    n=int(p.stdout.readline().split()[2]); data=p.stdout.read(n); p.stdout.read(1)
    if f.endswith('.pyc'): continue
    for i,l in enumerate(data.decode('utf-8','replace').split('\n'),1):
        if '/' not in l and 'VerifiedJudgeKr.' not in l: continue
        for m in tok.findall(l):
            h=look(m)
            if h: hits.append((f,i,h,l.strip()))
print('hits',len(hits),'files',len({h[0] for h in hits}))
kind=collections.defaultdict(list)
for h in hits:
    f=h[0]
    k='code/ci' if f.endswith(('.lean','.py','.sh','.js','.yml')) or f.startswith('.github') else 'data' if f.endswith(('.json','.tsv','.txt')) else 'md'
    kind[k].append(h)
for k,v in kind.items():
    print('==',k,len(v),'files',len({x[0] for x in v}))
    for x in sorted({x[0] for x in v})[:80]:
        xs=[y for y in v if y[0]==x]
        print(f'  {x}:{xs[0][1]} (+{len(xs)-1}) {xs[0][2]} | {xs[0][3][:130]}')
# 살아 있는 Lean import 전부가 파일로 있는가, 루트에서 닿지 않는 파일
mods={f[:-5].replace('/','.'):f for f in tree if f.endswith('.lean') and f.startswith('VerifiedJudgeKr')}
imps={}
for m,f in mods.items():
    imps[m]=re.findall(r'^import\s+(VerifiedJudgeKr\S*)',git('show',f'{tip}:{f}').decode(),re.M) if False else None
p2=subprocess.Popen(['git','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
for m,f in mods.items():
    p2.stdin.write(f'{tip}:{f}\n'.encode()); p2.stdin.flush()
    n=int(p2.stdout.readline().split()[2]); data=p2.stdout.read(n).decode(); p2.stdout.read(1)
    imps[m]=re.findall(r'^import\s+(VerifiedJudgeKr\S*)',data,re.M)
missing=sorted({(m,i) for m,v in imps.items() for i in v if i not in mods})
seen=set(); st=['VerifiedJudgeKr']
while st:
    m=st.pop()
    if m in seen or m not in mods: continue
    seen.add(m); st+=imps[m]
print('lean modules',len(mods),'missing imports',len(missing),missing[:10])
print('not reachable from root',len(set(mods)-seen),sorted(set(mods)-seen)[:30])
```

#### counts.py

```python
# 대장 집계, 대장↔Lean 대조, results.md 영역 표 합계. 작업 트리에서 실행한다.
import json,glob,re,collections
blocks={}; unchecked=[]
for f in glob.glob('VerifiedJudgeKr/**/Cases/*.lean',recursive=True):
    s=open(f).read()
    for m in re.finditer(r'^namespace (I\S+)\n(.*?)^end \1$',s,re.M|re.S):
        b=m.group(2); h=re.search(r'^## 쟁점 (\S+)',b,re.M)
        if not h: continue
        blocks[(f.split('/Cases/')[0],h.group(1))]=b
        a=re.findall(r'^#assert_no_extra_axioms (\S+)',b,re.M)
        unchecked+=[(f,t) for t in re.findall(r'^theorem (\S+)',b,re.M) if t not in a]
S=collections.defaultdict(collections.Counter); mism=[]
for f in glob.glob('docs/*/ledger/*.json'):
    a=f.split('/')[1]; r=json.load(open(f'docs/{a}/rules.json'))
    for i in json.load(open(f))['issues']:
        b=blocks.get((r['lean_dir'],i['id'])); h=bool(b and re.search(r'^theorem holding\b',b,re.M))
        if b is None or (h!=(i['status']=='proved') and not (h and i.get('partial'))): mism.append(i['id'])
        for k in (i['set'],'TOTAL'):
            c=S[k]; c['issues']+=1
            if i['status']=='proved':
                n=len(i.get('assessments',[])); c['proved']+=1; c['pure']+=n==0; c['assess']+=n
                c['weak']+=i.get('goal') in r.get('weak_goals',[])
            else: c['unproved']+=1
for k,c in S.items(): print(k,{x:c[x] for x in ('issues','proved','pure','assess','weak','unproved')})
print('ledger/Lean mismatch',len(mism),mism[:5],'| theorem without assert',len(unchecked))
print('전제가 있는데 consistent가 없는 블록',sum(1 for b in blocks.values() if re.search(r'^structure (Findings|Assessments)',b,re.M) and not re.search(r'^theorem consistent',b,re.M)))
body=open('docs/results.md').read().split('## 국세기본')[1].split('## 참고 영역')[0]
rows=[l for l in body.splitlines() if l.startswith('|') and 'README.md' in l]
T={k:[0,0] for k in ('indep','val','holdout','cal')}
for l in rows:
    c=[x.strip() for x in l.strip('|').split('|')]
    for k,n in zip(T,(2,3,4,5)):
        m=re.match(r'\**(\d+)/(\d+)',c[n])
        if m: T[k][0]+=int(m[1]); T[k][1]+=int(m[2])
print('results.md 영역 표',len(rows),'행',T)
```

#### links.py

```python
import subprocess,re,sys,posixpath,urllib.parse,collections
tip=sys.argv[1]
def git(*a): return subprocess.run(['git',*a],capture_output=True,check=True).stdout
tree=[p.decode() for p in git('ls-tree','-r','--name-only','-z',tip).split(b'\0') if p]
files=set(tree); dirs=set()
for f in tree:
    d=posixpath.dirname(f)
    while d and d not in dirs: dirs.add(d); d=posixpath.dirname(d)
text={}
def read(f):
    if f not in text: text[f]=git('show',f'{tip}:{f}').decode('utf-8','replace')
    return text[f]
def strip_code(s):
    s=re.sub(r'^(```|~~~).*?^\1[^\n]*$',lambda m:'\n'*m.group(0).count('\n'),s,flags=re.M|re.S)
    return re.sub(r'`[^`\n]*`',lambda m:'x'*len(m.group(0)) if '](' in m.group(0) else m.group(0),s)
def slugs(f):
    seen=collections.Counter(); out=set()
    body=re.sub(r'^(```|~~~).*?^\1[^\n]*$','',read(f),flags=re.M|re.S)
    for h in re.findall(r'^#{1,6}\s+(.*?)\s*#*$',body,re.M):
        h=re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',h)
        s=re.sub(r'[^\w\- ]','',h.lower()).replace(' ','-')
        out.add(s if not seen[s] else f'{s}-{seen[s]}'); seen[s]+=1
    return out
n=0;bad=[]
for f in tree:
    if not f.endswith('.md'): continue
    for ln,l in enumerate(strip_code(read(f)).split('\n'),1):
        links=re.findall(r'\]\(\s*<?((?:[^()\s<>]|\([^()\s]*\))+)>?(?:\s+"[^"]*")?\s*\)',l)+re.findall(r'(?:src|href)="([^"]+)"',l)+re.findall(r'^\s*\[[^\]^]+\]:\s+(\S+)',l)
        for u in links:
            if re.match(r'[a-z][a-z0-9+.-]*:',u,re.I): continue
            n+=1
            path,_,frag=u.partition('#'); path=urllib.parse.unquote(path); frag=urllib.parse.unquote(frag)
            t=f if not path else posixpath.normpath(path.lstrip('/') if path.startswith('/') else posixpath.join(posixpath.dirname(f),path))
            if t not in files and t not in dirs and t!='.': bad.append((f,ln,u,'대상 없음'))
            elif frag and t.endswith('.md') and frag not in slugs(t): bad.append((f,ln,u,'앵커 없음'))
print('md files',sum(f.endswith('.md') for f in tree),'internal links',n,'broken',len(bad))
for b in bad[:40]: print(*b,sep=' | ')
```

## 고친 결과

기준 커밋 `cced9a2f`. 위의 발견과 표는 고치기 전(`d7911d5e`) 상태다. Lean 빌드는 하지 않았다.

| 발견 | 처리 |
|---|---|
| 1. 절대 경로 21줄 | `docs/opposite_check_new_a.md` 10줄, `_b.md` 11줄의 `source` 줄을 `source "$VJK_ENV"`로 바꾸고, 두 문서 앞에 `$VJK_ENV` 설명을 한 줄씩 넣었다. 설명 두 줄이 더해져 줄 번호는 2씩 밀렸다. |
| 3. 컴파일 로그 | `docs/nts14/review_compile.log`를 `git rm`했다. 이를 가리키는 곳은 이 문서뿐이다(위 발견 3과 결과 표의 기록). |
| 5. `docs/results.md`의 두 명령 | TSV·`gen.sh` 재생성은 `build.py <영역> <사건번호>`로 바꾸고, 없는 옵션 `--legalize-kr`는 지웠다. |
| 이 문서의 검색 패턴 글 | 아래 검사에 걸리던 두 곳을 `/[U]sers/` 꼴로 바꿨다. 뜻은 같다. |
| 1·5의 이력 | squash, rebase는 하지 않았다. 앞선 커밋에는 경로와 로그가 남아 있다(사람이 정할 것). |

### 남긴 것 (무엇으로 바꿀지 분명하지 않음)

- `scripts/batch2/count_articles.py:60`, `:90`: 지운 TSV를 읽고 `docs/batch2/coverage.json`을 빈 결과로 덮어쓴다. 스크립트를 지울지, 실패하게 할지, 대장에서 다시 세게 할지 정해야 한다. **그 전에는 실행하지 않는다.**
- `scripts/batch2/run_domain.py:22`: 지운 `scripts/<영역>/tsv_from_extract.py`를 부른다. `scripts/batch2/`의 다른 스크립트는 실행해 보지 않았다.
- `docs/batch2/prompt_a.md:7`, `docs/batch2/protocol.md`: 옛 구조의 작업 지시다.
- `docs/pit_onehouse/README.md:177`, `:178`: 지웠다고 밝힌 절 안의 명령이다.

`docs/handoff.md`의 14행과 17행은 낡았다. 마지막 통합에서 고치기로 해 그대로 두었다.

### 통합 뒤 다시 돌리는 검사

커밋한 트리 전체를 본다. **출력 0줄이 통과**이고, 이때 마지막 `grep`의 종료 코드는 1이다. 커밋 꼬리말 주소 `noreply@anthropic.com`은 제외한다.
`/tmp/`는 이 맥의 작업 폴더(`claude-501`, `vjk.`)만 본다. `/tmp/claude-0/`은 다른 기계의 경로다. 커밋 이력과 알려진 형식이 아닌 비밀 값은 보지 않는다.

```sh
P='/[U]sers/|/[p]rivate/|/[v]ar/folders/|/tmp/(claude-501|vjk\.)|ghp_[A-Za-z0-9]{30}|gho_[A-Za-z0-9]{30}|github_pat_[A-Za-z0-9_]{30}|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|xox[baprs]-[0-9A-Za-z-]{10}|-----BEGIN [A-Z ]*PRIVATE KEY|Bearer [A-Za-z0-9._-]{20}|([Aa][Pp][Ii][_-]?[Kk][Ee][Yy]|[Tt][Oo][Kk][Ee][Nn]|[Ss][Ee][Cc][Rr][Ee][Tt]|[Pp]ass(wor|w)d)["'\'']?[[:space:]]*[=:][[:space:]]*["'\''][^"'\''[:space:]]{8}|[?&]OC=[A-Za-z0-9]|[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}'; git grep -anE "$P" HEAD -- . | LC_ALL=C sed 's/noreply@anthropic\.com//g' | LC_ALL=C grep -aE "$P"
```
