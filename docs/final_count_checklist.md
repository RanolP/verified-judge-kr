# 마지막 통합용 수 점검표

기준 상태: `d7911d5e`(통합본). 이 문서를 만든 작업 트리의 대장·Lean은 `d7911d5e`와 같다.
수는 순서대로 쟁점 · 증명 · 판단 전제 없이 증명 · 미증명 · 부분 증명이다. 전체: **4,752 · 1,827 · 874 · 2,925 · 799**.
명령은 모두 저장소 루트에서 실행한다. 빌드는 필요 없다.

## 통합 뒤 순서

1. 생성 파일을 갱신한다(파일을 고친다).

```sh
export PYTHONDONTWRITEBYTECODE=1
for d in docs/*/; do a=$(basename "$d"); if [ -f "$d/rules.json" ] && [ -d "$d/ledger" ]; then python3 scripts/ledger/summary.py "$a" --write >/dev/null || echo "FAIL $a"; fi; done
python3 scripts/ledger/progress.py
python3 scripts/render_metrics_svg.py
git status --short
```

`d7911d5e`와 같은 대장에서는 바뀌는 파일이 없다(임시 사본에서 1단계를 실행해 바뀐 파일 0, 종료 0).

2. 최종 수를 낸다(영역별 한 줄과 `TOTAL`).

```sh
python3 -I -c "import json,glob,collections as c;A=c.defaultdict(c.Counter);[A[k].update(issues=1,proved=i['status']=='proved',pure=i['status']=='proved' and not i.get('assessments'),unproved=i['status']=='unproved',partial=bool(i.get('partial'))) for f in glob.glob('docs/*/ledger/*.json') for i in json.load(open(f))['issues'] for k in (f.split('/')[1],'TOTAL')];[print(a,*(A[a][k] for k in ('issues','proved','pure','unproved','partial'))) for a in sorted(A)]"
```

3. 아래 "문서 대조" 명령을 돌린다. 지금 결과는 `영역 README 표 행 169 + cit52 행 11`, `합계표 행 6` 두 번, `어긋남 0`이다. 행 수가 줄었으면 표 모양이 바뀌어 대조에서 빠진 것이다.
4. "짝 검사"와 "검사 끈 곳" 명령을 돌린다.
5. 아래 "지금 고칠 곳"을 고친다. 손으로 쓴 수(표 B)는 어긋남이 나온 줄만 고친다.

## 1·2. 수가 적힌 곳과 대조 결과

### 표 A. 지금 고칠 곳 (이미 어긋남)

| 파일:줄 | 적힌 수 | 대장의 수 | 고칠 내용 |
|---|---|---|---|
| `docs/cit28/ledger_report.md:3` | 증명 18(판단 전제 없음 12, 결론 일부만 7), 미증명 63 | 18(11, 7), 63 | 12 → 11 |
| `docs/cit34/ledger_report.md:3` | 증명 6(판단 전제 없음 5, 결론 일부만 4), 미증명 14 | 7(4, 4), 13 | 6→7, 5→4, 14→13 |
| `docs/ltx106/review_notes.md:35` | "지금 증명은 15개다" | 16 | "검토 뒤 증명은 15개였다"로 바꾸거나 16으로 고친다 |

### 표 B. 현재 수를 적은 곳 (지금은 맞음, 통합 뒤 확인)

| 파일:줄 | 적힌 수 | 수를 만드는 명령 |
|---|---|---|
| `README.md:31-36` | 세트별·합계 표(4,752 · 1,827 · 874, 받은 판단 전제 1,371) | 없음(손으로 옮김). "문서 대조"가 확인 |
| `README.md:38` | 증명 1,827, 요건 하나만 637, 미증명 2,925 | 없음. "문서 대조"가 대장 값을 나란히 찍음(눈으로 비교) |
| `docs/results.md:12-19` | 세트별·합계 표 | 없음. "문서 대조"가 확인 |
| `docs/ledger_progress.md` 표와 188행 | 영역·세트별, 합계 | `python3 scripts/ledger/progress.py` |
| `docs/<영역>/ledger_summary.json` | 영역별 집계 | `python3 scripts/ledger/summary.py <영역> --write` |
| `docs/metrics.svg` | 61개 영역 그림 | `python3 scripts/render_metrics_svg.py` (`--check`) |
| `docs/cit52/README.md:42-52` | 열이 세트인 표 | 없음. "문서 대조"가 확인 |
| `docs/cit52/README.md:54-57` | 증명 80, 판단 전제 79, `Related` 31, `rational` 계열 67, `Denied` 32 | 없음. 이번에 한 번 세어 맞음. 57행의 10개·11개는 **세지 않았다** |
| `docs/cit52/README.md:92` | `rule_gap` 14 | 없음. 표의 10+1+3과 맞음 |
| `docs/ntc9/README.md:31` | 증명 30, 약한 목표 25, `Omitted` 14 | 없음. 이번에 세어 맞음 |
| `docs/ntc9/rules_notes.md:29`, `docs/nts14/rules_notes.md:97`, `docs/nts15/rules_notes.md:78`, `docs/nts48/rules_notes.md:8`, `docs/vat26/rules_notes.md:79` | 30 / 31 / 36(그중 35) / 0·59 / 40 | 없음. 대장과 맞음 |
| 영역 README 60개의 결과 표 | 아래 표 C | 없음. "문서 대조"가 확인 |

`docs/handoff.md`에는 새 구조의 쟁점·증명 수가 없다(옛 구조의 재현 수만 있다). `README.md`·`results.md`의 옛 재현 수는 이 점검의 대상이 아니다.

### 그 시점 기록 (고치지 않음)

- **첫머리에 날짜나 커밋이 있는 문서:** `docs/`의 `statute_version_*`, `independent_review_*`, `fulltext_review_*`, `lower_court_*`, `opposite_check*`, `opposite_fix*`, `contested_exceptions*`, `cross_area_consistency.md`, `unproved_review_*`, `prepush_check.md`, 영역별 `review_notes.md` 가운데 첫머리에 날짜·커밋이 있는 것. 수를 하나씩 대조하지 않았다.
- **날짜·커밋은 없지만 그때의 작업 결과를 적은 기록.** 지금 수와 다를 수 있다. 오해를 막으려면 첫머리에 날짜를 붙인다.

| 파일:줄 | 적힌 수 | 지금 대장 |
|---|---|---|
| `docs/gift38/review_notes.md:6` | 증명 34, 미증명 46 | 35, 45 |
| `docs/gift48/review_notes.md:5` | 증명 9, 미증명 14 | 8, 15 |
| `docs/nts81/review_notes.md:48`, `:78` | 증명 18, 미증명 24 | 19, 23 |
| `docs/vat17/review_notes.md:113` | 증명 19, 미증명 57 | 20, 56 |
| `docs/vat21/review_notes.md:68` | 증명 13, 미증명 14 | 14, 13 |
| `docs/gift2/review_notes.md:103` | 미증명 35 | 36 |
| `docs/vat6/review_notes.md:23` | 증명 28 | 29 |
| `docs/nts47/review_notes.md:55`, `docs/vat29/review_notes.md:9` | "검토 전" 33 / 31 | 검토 전 수라 비교하지 않음 |
| `docs/cit34/ledger_report.md:5`, `docs/cit41/ledger_report.md:5` | "검토 전" 수 | 비교하지 않음 |
| `docs/cit41/ledger_report.md:3` | 증명 11(전제 없음 5), 일부 7, 미증명 20 | 맞음 |
| `docs/<영역>/lower_court_notes.md:5`, `hidden_assessment_review.md` | 작업 대상 쟁점 수 | 당시 대상 수라 비교하지 않음 |

찾은 방법: `증명·미증명·부분 증명`에 붙은 수와 `쟁점 N` 꼴의 정규식 검색이다. 다른 말로 적은 수(예: "7건 내림")와 문서 본문 깊은 곳의 `쟁점 N`은 빠졌을 수 있다.

### 문서 대조

```sh
python3 -I - <<'EOF'
import json,glob,re,collections
S={'보정용':['calibration'],'검증용':['validation'],'hold-out':['holdout'],'hold-out2':['holdout2'],'옛 검증용':['post_validation'],'옛 hold-out':['post_holdout'],'이전 시험':['transfer'],'이전(transfer) 시험':['transfer']}
C=collections.defaultdict(collections.Counter)
for f in glob.glob('docs/*/ledger/*.json'):
    a=f.split('/')[1]
    for i in json.load(open(f))['issues']:
        p=i['status']=='proved'; na=len(i.get('assessments',[])) if p else 0
        c=C[a,i['set']]; c['쟁점']+=1; c['증명됨']+=p; c['판단 전제 없이']+=p and not na; c['받은 판단 전제 수']+=na
        c['미증명']+=not p; c['그중 부분 증명']+=bool(i.get('partial'))
        if p: c['with']+=bool(na); c['same']+=bool(i.get('same_case_doctrine'))
        else: c['u:'+i['unproved_kind']]+=1
bad=[]; rows=0
for f in sorted(glob.glob('docs/*/README.md')):
    a=f.split('/')[1]; hdr=None; seen=set()
    for n,l in enumerate(open(f).read().split('\n'),1):
        if re.match(r'#+ 이전 구조',l): break
        if not l.startswith('|'): hdr=None; continue
        c=[x.strip() for x in l.strip('|').split('|')]
        if c[0]=='세트': hdr=c; continue
        if not hdr or c[0] not in S: continue
        st=S[c[0]][0]; seen.add(st); rows+=1
        for k,v in zip(hdr[1:],c[1:]):
            if k in ('옛 재현',): continue
            if v!=str(C[a,st][k]): bad.append(f'{f}:{n} {c[0]} {k} 적힘={v} 대장={C[a,st][k]}')
    miss={s for (x,s) in C if x==a}-seen
    if a!='cit52' and miss: bad.append(f'{f} 표에 없는 세트 {sorted(miss)}')
# cit52: 세트가 열
f='docs/cit52/README.md'; L=open(f).read().split('\n'); cols=('calibration','validation','holdout')
keys={'새 구조: 증명됨':'증명됨','└ 판단 전제 없이 사실과 규칙만으로':'판단 전제 없이','└ 법원의 판단을 전제로 받음(쟁점 수)':'with','└ 받은 판단 전제의 개수':'받은 판단 전제 수','└ 같은 판결이 세운 법리로 증명':'same','새 구조: 미증명':'미증명','└ 판결문에 필요한 구절이 없음(`no_facts`)':'u:no_facts','└ 규칙이 그 법리를 담지 않음(`rule_gap`)':'u:rule_gap','└ 어휘로 옮길 수 없음(`vocab_gap`)':'u:vocab_gap','└ 법원이 결론을 내지 않음(`court_undetermined`)':'u:court_undetermined','└ 그중 부분 증명 있음':'그중 부분 증명'}
got=0
for n,l in enumerate(L,1):
    c=[x.strip() for x in l.strip('|').split('|')]
    if l.startswith('|') and c[0] in keys and got<len(keys):
        got+=1
        for st,v in zip(cols,c[1:]):
            if v.split('/')[0]!=str(C['cit52',st][keys[c[0]]]): bad.append(f'{f}:{n} {st} {c[0]} 적힘={v} 대장={C["cit52",st][keys[c[0]]]}')
print('영역 README 표 행',rows,'+ cit52 행',got)
# 루트 README, results.md 합계표
T=collections.Counter(); bys=collections.defaultdict(collections.Counter)
GROUP={'calibration':'보정용','validation':'검증용','holdout':'hold-out','holdout2':'1세대1주택 별도 세트','post_validation':'1세대1주택 별도 세트','post_holdout':'1세대1주택 별도 세트','transfer':'이전(transfer) 시험'}
for (a,s),c in C.items(): bys[GROUP[s]].update(c); bys['합계'].update(c)
for f in ('README.md','docs/results.md'):
    got=0
    for n,l in enumerate(open(f).read().split('\n'),1):
        c=[x.strip().replace(',','').strip('*') for x in l.strip('|').split('|')]
        if l.startswith('|') and c[0] in bys and len(c)==6 and got<6:
            got+=1
            for k,v in zip(('쟁점',None,'증명됨','판단 전제 없이','받은 판단 전제 수'),c[1:]):
                if k and v!=str(bys[c[0]][k]): bad.append(f'{f}:{n} {c[0]} {k} 적힘={v} 대장={bys[c[0]][k]}')
    print(f,'합계표 행',got)
t=bys['합계']; weak=0
for f in glob.glob('docs/*/ledger/*.json'):
    w=json.load(open(f'docs/{f.split("/")[1]}/rules.json')).get('weak_goals',[])
    weak+=sum(i['status']=='proved' and i.get('goal') in w for i in json.load(open(f))['issues'])
s=open('README.md').read()
for label,val in (('증명됨',t['증명됨']),('요건 하나',weak),('미증명은',t['미증명'])):
    for n,l in enumerate(s.split('\n'),1):
        if l.startswith('증명됨 '):
            print(f'README.md:{n} 적힌 문장: {l}  / 대장: 증명 {t["증명됨"]}, 약한 목표 {weak}, 미증명 {t["미증명"]}')
    break
print('어긋남',len(bad)); print('\n'.join(bad))
EOF
```

## 3. 대장과 Lean 사건 파일의 짝

```sh
python3 -I - <<'EOF'
import json,glob,re,os,collections
def code(p): return re.sub(r'/-.*?-/',lambda m:'\n'*m.group(0).count('\n'),open(p).read(),flags=re.S)
R=collections.defaultdict(list); blocks=ledger_issues=0
dirs={}
for rj in glob.glob('docs/*/rules.json'):
    a=rj.split('/')[1]
    if os.path.isdir(f'docs/{a}/ledger'): dirs[a]=json.load(open(rj))['lean_dir']
for a,ld in dirs.items():
    mods={}
    for f in glob.glob(f'docs/{a}/ledger/*.json'):
        d=json.load(open(f)); mods[d['module'].split('.')[-1]]=d
    files={os.path.basename(p)[:-5]:p for p in glob.glob(f'{ld}/Cases/*.lean')}
    for m in set(mods)-set(files): R['대장만 있음(파일)'].append(f'{a}/{mods[m]["case"]}')
    for m in set(files)-set(mods): R['Lean만 있음(파일)'].append(files[m])
    agg=f'{ld}/Cases.lean'
    imp={x.split('.')[-1] for x in re.findall(r'^import\s+(\S+\.Cases\.\S+)',open(agg).read(),re.M)} if os.path.exists(agg) else set()
    for m in set(files)-imp: R['Cases.lean import 빠짐'].append(files[m])
    for m,d in mods.items():
        if m not in files: continue
        B={}
        for x in re.finditer(r'^namespace (I\S+)\n(.*?)^end \1$',open(files[m]).read(),re.M|re.S):
            h=re.search(r'^## 쟁점 (\S+)',x.group(2),re.M)
            body=re.sub(r'/-.*?-/','',x.group(2),flags=re.S)
            if h: B[h.group(1)]=body
        blocks+=len(B)
        ids={i['id'] for i in d['issues']}
        for k in set(B)-ids: R['Lean만 있음(쟁점)'].append(f'{a}/{k}')
        for i in d['issues']:
            ledger_issues+=1
            b=B.get(i['id'])
            if b is None: R['대장만 있음(쟁점)'].append(f'{a}/{i["id"]}'); continue
            h=bool(re.search(r'^theorem holding\b',b,re.M)); p=bool(re.search(r'^theorem partial_holding\b',b,re.M))
            if i['status']=='proved' and not h: R['proved인데 정리 없음'].append(f'{a}/{i["id"]}')
            if i['status']!='proved' and h: R['정리 있는데 미증명'].append(f'{a}/{i["id"]}')
            if bool(i.get('partial'))!=p: R['partial 불일치'].append(f'{a}/{i["id"]}')
# 루트에서 닿지 않는 모듈, 대장 영역에 속하지 않는 사건 파일
mods={p[:-5].replace('/','.'):p for p in glob.glob('VerifiedJudgeKr/**/*.lean',recursive=True)}
seen=set(); st=['VerifiedJudgeKr']
while st:
    m=st.pop()
    if m in seen: continue
    seen.add(m)
    p=mods.get(m,m.replace('.','/')+'.lean')
    if not os.path.exists(p): R['없는 모듈 import'].append(m); continue
    st+=re.findall(r'^import\s+(VerifiedJudgeKr\S*)',open(p).read(),re.M)
R['루트에서 닿지 않는 모듈']+=sorted(set(mods)-seen)
for p in glob.glob('VerifiedJudgeKr/**/Cases/*.lean',recursive=True):
    if p.split('/Cases/')[0] not in dirs.values(): R['영역 없는 사건 파일'].append(p)
print('영역',len(dirs),'대장 쟁점',ledger_issues,'Lean 쟁점 블록',blocks,'모듈',len(mods))
for k in ['proved인데 정리 없음','정리 있는데 미증명','partial 불일치','대장만 있음(파일)','Lean만 있음(파일)','대장만 있음(쟁점)','Lean만 있음(쟁점)','Cases.lean import 빠짐','루트에서 닿지 않는 모듈','없는 모듈 import','영역 없는 사건 파일']:
    print(k,len(R[k]),*R[k][:20])
EOF
```

지금 결과(종료 0): 영역 61, 대장 쟁점 4,752, Lean 쟁점 블록 4,752, 모듈 4,089(루트 `VerifiedJudgeKr.lean` 제외).

| 검사 | 개수 |
|---|---:|
| proved인데 정리 없음 | 0 |
| 정리 있는데 미증명 | 0 |
| 부분 증명 표시와 `partial_holding` 불일치 | 0 |
| 대장만 있음(파일 / 쟁점) | 0 / 0 |
| Lean만 있음(파일 / 쟁점) | 0 / 0 |
| `Cases.lean`의 import 빠짐 | 0 |
| 루트에서 닿지 않는 모듈 | 0 |
| 없는 모듈 import | 0 |
| 영역 없는 사건 파일 | 0 |

문제 사건번호는 없다. 임시 사본에서 import 한 줄을 지우고 `holding` 이름을 바꾸면 `cit52/2000두5494-2`와 `C2000Du5494.lean`이 잡히는 것을 확인했다.

## 4. 검사를 끈 곳

```sh
python3 -I - <<'EOF'
import glob,re,collections
C=collections.Counter(); ex=collections.defaultdict(list)
pat={k:re.compile(v) for k,v in {'sorry':r'\bsorry\b','admit':r'\badmit\b','axiom 선언':r'^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable)\s+)*axiom\s','native_decide':r'\bnative_decide\b','ofReduceBool':r'ofReduceBool','implemented_by/extern/unsafe':r'implemented_by|@\[extern|\bunsafe\b','skipKernelTC':r'skipKernelTC'}.items()}
for p in glob.glob('**/*.lean',recursive=True):
    if p.startswith('.lake'): continue
    s=re.sub(r'/-.*?-/',lambda m:'\n'*m.group(0).count('\n'),open(p).read(),flags=re.S)
    for n,l in enumerate(s.split('\n'),1):
        l=l.split('--')[0]
        for k,r in pat.items():
            if r.search(l): C[k]+=1; ex[k].append(f'{p}:{n}')
        for o in re.findall(r'\bset_option\s+(\S+\s+\S+)',l): C['set_option '+o]+=1; ex['set_option '+o].append(f'{p}:{n}')
for k in list(pat)+sorted(x for x in C if x.startswith('set_option')): print(k,C[k],*(ex[k][:8] if not k.startswith('set_option linter') else []))
EOF
```

지금 결과(종료 0, 주석 제외): `sorry` 0, `admit` 0, `axiom` 선언 0, `native_decide` 0, `ofReduceBool` 0, `implemented_by`·`extern`·`unsafe` 0, `skipKernelTC` 0.
`set_option`은 `linter.unusedVariables false` 3,966곳뿐이다(사건 파일마다 하나. 경고만 끄고 증명 검사는 끄지 않는다). `lakefile.lean`의 옵션은 `autoImplicit false`뿐이다.
임시 사본에 `sorry`와 `set_option debug.skipKernelTC true`를 심으면 잡힌다.
이 검색은 글자 검색이다. 공리 의존은 사건 파일의 `#assert_no_extra_axioms`가 빌드 때 확인하며, 이번에는 빌드하지 않았다.

## 표 C. 영역 README의 결과 표 (`d7911d5e`)

"문서 대조"가 통과한 값이다. 열은 쟁점 · 증명 · 판단 전제 없이 · 미증명 · 부분 증명이다.

| 파일:줄 | 세트 | 쟁점 | 증명 | 전제 없이 | 미증명 | 부분 |
|---|---|---:|---:|---:|---:|---:|
| `docs/acq10/README.md:26` | 보정용 | 23 | 14 | 5 | 9 | 4 |
| `docs/acq10/README.md:27` | 검증용 | 13 | 5 | 2 | 8 | 5 |
| `docs/acq10/README.md:28` | hold-out | 23 | 6 | 1 | 17 | 13 |
| `docs/acq7/README.md:27` | 보정용 | 39 | 17 | 15 | 22 | 0 |
| `docs/acq7/README.md:28` | 검증용 | 34 | 15 | 11 | 19 | 0 |
| `docs/acq7/README.md:29` | hold-out | 44 | 21 | 17 | 23 | 0 |
| `docs/adm19/README.md:27` | 보정용 | 21 | 21 | 21 | 0 | 0 |
| `docs/adm19/README.md:28` | 검증용 | 12 | 6 | 5 | 6 | 0 |
| `docs/adm19/README.md:29` | hold-out | 11 | 9 | 9 | 2 | 1 |
| `docs/cit19/README.md:27` | 보정용 | 43 | 16 | 12 | 27 | 9 |
| `docs/cit19/README.md:28` | 검증용 | 11 | 3 | 3 | 8 | 1 |
| `docs/cit19/README.md:29` | hold-out | 20 | 11 | 8 | 9 | 5 |
| `docs/cit25/README.md:27` | 보정용 | 29 | 3 | 2 | 26 | 6 |
| `docs/cit25/README.md:28` | 검증용 | 3 | 0 | 0 | 3 | 1 |
| `docs/cit25/README.md:29` | hold-out | 17 | 7 | 4 | 10 | 3 |
| `docs/cit28/README.md:27` | 보정용 | 41 | 8 | 5 | 33 | 2 |
| `docs/cit28/README.md:28` | 검증용 | 5 | 2 | 2 | 3 | 0 |
| `docs/cit28/README.md:29` | hold-out | 35 | 8 | 4 | 27 | 2 |
| `docs/cit34/README.md:27` | 보정용 | 15 | 4 | 4 | 11 | 0 |
| `docs/cit34/README.md:28` | 검증용 | 5 | 3 | 0 | 2 | 0 |
| `docs/cit40/README.md:27` | 보정용 | 35 | 1 | 0 | 34 | 2 |
| `docs/cit40/README.md:28` | 검증용 | 18 | 0 | 0 | 18 | 3 |
| `docs/cit40/README.md:29` | hold-out | 35 | 2 | 1 | 33 | 5 |
| `docs/cit41/README.md:27` | 보정용 | 17 | 5 | 3 | 12 | 6 |
| `docs/cit41/README.md:28` | 검증용 | 14 | 6 | 2 | 8 | 1 |
| `docs/cit67/README.md:27` | 보정용 | 35 | 11 | 8 | 24 | 2 |
| `docs/cit67/README.md:28` | 검증용 | 5 | 1 | 0 | 4 | 0 |
| `docs/cit67/README.md:29` | hold-out | 37 | 15 | 15 | 22 | 0 |
| `docs/cit93/README.md:27` | 보정용 | 23 | 9 | 4 | 14 | 0 |
| `docs/cit93/README.md:28` | 검증용 | 46 | 16 | 7 | 30 | 4 |
| `docs/cit93/README.md:29` | hold-out | 14 | 3 | 3 | 11 | 0 |
| `docs/copyright/README.md:27` | 보정용 | 140 | 51 | 20 | 89 | 11 |
| `docs/copyright/README.md:28` | 검증용 | 100 | 31 | 10 | 69 | 4 |
| `docs/defamation/README.md:27` | 보정용 | 102 | 7 | 2 | 95 | 0 |
| `docs/defamation/README.md:28` | 검증용 | 63 | 2 | 1 | 61 | 0 |
| `docs/dui44/README.md:26` | 보정용 | 48 | 27 | 7 | 21 | 9 |
| `docs/dui44/README.md:27` | 검증용 | 21 | 10 | 4 | 11 | 6 |
| `docs/dui44/README.md:28` | hold-out | 15 | 11 | 2 | 4 | 4 |
| `docs/farm69/README.md:26` | 보정용 | 7 | 0 | 0 | 7 | 3 |
| `docs/farm69/README.md:27` | 검증용 | 2 | 1 | 0 | 1 | 0 |
| `docs/farm69/README.md:28` | hold-out | 25 | 18 | 13 | 7 | 4 |
| `docs/gift2/README.md:27` | 보정용 | 13 | 3 | 3 | 10 | 1 |
| `docs/gift2/README.md:28` | 검증용 | 42 | 19 | 6 | 23 | 8 |
| `docs/gift2/README.md:29` | hold-out | 10 | 7 | 2 | 3 | 0 |
| `docs/gift35/README.md:26` | 보정용 | 15 | 8 | 4 | 7 | 4 |
| `docs/gift35/README.md:27` | 검증용 | 4 | 2 | 2 | 2 | 1 |
| `docs/gift35/README.md:28` | hold-out | 8 | 8 | 1 | 0 | 0 |
| `docs/gift38/README.md:27` | 보정용 | 22 | 13 | 13 | 9 | 0 |
| `docs/gift38/README.md:28` | 검증용 | 58 | 22 | 11 | 36 | 0 |
| `docs/gift44/README.md:26` | 보정용 | 3 | 2 | 0 | 1 | 0 |
| `docs/gift44/README.md:27` | hold-out | 11 | 9 | 1 | 2 | 2 |
| `docs/gift45/README.md:26` | 보정용 | 35 | 20 | 5 | 15 | 12 |
| `docs/gift45/README.md:27` | 검증용 | 45 | 24 | 6 | 21 | 14 |
| `docs/gift45/README.md:28` | hold-out | 58 | 23 | 7 | 35 | 27 |
| `docs/gift48/README.md:27` | 보정용 | 5 | 4 | 2 | 1 | 1 |
| `docs/gift48/README.md:28` | 검증용 | 6 | 2 | 1 | 4 | 0 |
| `docs/gift48/README.md:29` | hold-out | 12 | 2 | 1 | 10 | 2 |
| `docs/inh13/README.md:26` | 보정용 | 17 | 11 | 6 | 6 | 2 |
| `docs/inh13/README.md:27` | 검증용 | 1 | 1 | 1 | 0 | 0 |
| `docs/inh13/README.md:28` | hold-out | 34 | 12 | 5 | 22 | 10 |
| `docs/inh60/README.md:26` | 보정용 | 84 | 18 | 1 | 66 | 22 |
| `docs/inh60/README.md:27` | 검증용 | 33 | 13 | 0 | 20 | 8 |
| `docs/inh60/README.md:28` | hold-out | 55 | 11 | 0 | 44 | 10 |
| `docs/lease3/README.md:26` | 보정용 | 82 | 28 | 8 | 54 | 22 |
| `docs/lease3/README.md:27` | 검증용 | 29 | 11 | 6 | 18 | 11 |
| `docs/lease3/README.md:28` | hold-out | 45 | 14 | 11 | 31 | 17 |
| `docs/ltx106/README.md:27` | 보정용 | 14 | 8 | 6 | 6 | 0 |
| `docs/ltx106/README.md:28` | 검증용 | 8 | 6 | 6 | 2 | 0 |
| `docs/ltx106/README.md:29` | hold-out | 5 | 2 | 2 | 3 | 1 |
| `docs/lux13/README.md:26` | 보정용 | 8 | 4 | 0 | 4 | 3 |
| `docs/lux13/README.md:27` | 검증용 | 3 | 2 | 0 | 1 | 1 |
| `docs/lux13/README.md:28` | hold-out | 32 | 13 | 4 | 19 | 14 |
| `docs/metro13/README.md:26` | 보정용 | 35 | 15 | 4 | 20 | 16 |
| `docs/metro13/README.md:27` | 검증용 | 3 | 3 | 1 | 0 | 0 |
| `docs/metro13/README.md:28` | hold-out | 72 | 27 | 1 | 45 | 28 |
| `docs/ntc9/README.md:27` | 보정용 | 22 | 15 | 11 | 7 | 0 |
| `docs/ntc9/README.md:28` | 검증용 | 6 | 2 | 2 | 4 | 0 |
| `docs/ntc9/README.md:29` | hold-out | 24 | 13 | 12 | 11 | 2 |
| `docs/nts14/README.md:27` | 보정용 | 29 | 6 | 5 | 23 | 0 |
| `docs/nts14/README.md:28` | 검증용 | 50 | 1 | 0 | 49 | 0 |
| `docs/nts14/README.md:29` | hold-out | 46 | 24 | 20 | 22 | 0 |
| `docs/nts15/README.md:27` | 보정용 | 62 | 17 | 17 | 45 | 0 |
| `docs/nts15/README.md:28` | 검증용 | 2 | 1 | 1 | 1 | 0 |
| `docs/nts15/README.md:29` | hold-out | 56 | 18 | 18 | 38 | 0 |
| `docs/nts22/README.md:27` | 보정용 | 27 | 20 | 18 | 7 | 2 |
| `docs/nts22/README.md:28` | 검증용 | 3 | 1 | 1 | 2 | 0 |
| `docs/nts22/README.md:29` | hold-out | 12 | 9 | 6 | 3 | 1 |
| `docs/nts26/README.md:26` | 보정용 | 40 | 17 | 1 | 23 | 18 |
| `docs/nts26/README.md:27` | 검증용 | 44 | 12 | 0 | 32 | 23 |
| `docs/nts39/README.md:26` | 보정용 | 19 | 10 | 2 | 9 | 8 |
| `docs/nts39/README.md:27` | 검증용 | 4 | 2 | 1 | 2 | 1 |
| `docs/nts39/README.md:28` | hold-out | 102 | 66 | 10 | 36 | 18 |
| `docs/nts45/README.md:26` | 보정용 | 29 | 13 | 7 | 16 | 5 |
| `docs/nts45/README.md:27` | 검증용 | 25 | 9 | 6 | 16 | 9 |
| `docs/nts47/README.md:27` | 보정용 | 10 | 6 | 1 | 4 | 1 |
| `docs/nts47/README.md:28` | 검증용 | 44 | 21 | 11 | 23 | 0 |
| `docs/nts47/README.md:29` | hold-out | 16 | 3 | 3 | 13 | 1 |
| `docs/nts48/README.md:27` | 보정용 | 26 | 0 | 0 | 26 | 1 |
| `docs/nts48/README.md:28` | 검증용 | 15 | 0 | 0 | 15 | 0 |
| `docs/nts48/README.md:29` | hold-out | 18 | 0 | 0 | 18 | 2 |
| `docs/nts55/README.md:26` | 보정용 | 20 | 12 | 4 | 8 | 7 |
| `docs/nts55/README.md:27` | 검증용 | 3 | 2 | 1 | 1 | 1 |
| `docs/nts55/README.md:28` | hold-out | 27 | 7 | 3 | 20 | 6 |
| `docs/nts81/README.md:27` | 보정용 | 10 | 6 | 3 | 4 | 0 |
| `docs/nts81/README.md:28` | 검증용 | 32 | 13 | 9 | 19 | 2 |
| `docs/pit101/README.md:27` | 보정용 | 20 | 7 | 5 | 13 | 6 |
| `docs/pit101/README.md:28` | 검증용 | 6 | 1 | 0 | 5 | 2 |
| `docs/pit101/README.md:29` | hold-out | 17 | 7 | 4 | 10 | 3 |
| `docs/pit104/README.md:26` | 보정용 | 19 | 5 | 0 | 14 | 7 |
| `docs/pit104/README.md:27` | 검증용 | 7 | 2 | 1 | 5 | 1 |
| `docs/pit104/README.md:28` | hold-out | 7 | 3 | 2 | 4 | 2 |
| `docs/pit127/README.md:27` | 보정용 | 27 | 9 | 5 | 18 | 0 |
| `docs/pit127/README.md:28` | 검증용 | 44 | 16 | 11 | 28 | 0 |
| `docs/pit127/README.md:29` | hold-out | 15 | 11 | 10 | 4 | 0 |
| `docs/pit17/README.md:27` | 보정용 | 10 | 4 | 2 | 6 | 3 |
| `docs/pit17/README.md:28` | 검증용 | 7 | 3 | 2 | 4 | 0 |
| `docs/pit17/README.md:29` | hold-out | 8 | 6 | 6 | 2 | 0 |
| `docs/pit20/README.md:27` | 보정용 | 31 | 16 | 7 | 15 | 3 |
| `docs/pit20/README.md:28` | 검증용 | 14 | 1 | 0 | 13 | 0 |
| `docs/pit20/README.md:29` | hold-out | 19 | 4 | 1 | 15 | 0 |
| `docs/pit39/README.md:27` | 이전 시험 | 27 | 4 | 1 | 23 | 2 |
| `docs/pit80/README.md:27` | 보정용 | 18 | 11 | 11 | 7 | 1 |
| `docs/pit80/README.md:28` | 검증용 | 3 | 1 | 1 | 2 | 0 |
| `docs/pit80/README.md:29` | hold-out | 25 | 14 | 8 | 11 | 0 |
| `docs/pit88/README.md:27` | 보정용 | 19 | 9 | 9 | 10 | 5 |
| `docs/pit88/README.md:28` | 검증용 | 4 | 2 | 1 | 2 | 2 |
| `docs/pit88/README.md:29` | hold-out | 64 | 48 | 43 | 16 | 6 |
| `docs/pit94/README.md:27` | 보정용 | 15 | 4 | 1 | 11 | 4 |
| `docs/pit94/README.md:28` | 검증용 | 2 | 1 | 0 | 1 | 0 |
| `docs/pit94/README.md:29` | hold-out | 1 | 0 | 0 | 1 | 0 |
| `docs/pit96/README.md:26` | 보정용 | 21 | 4 | 3 | 17 | 17 |
| `docs/pit96/README.md:27` | 검증용 | 1 | 0 | 0 | 1 | 1 |
| `docs/pit96/README.md:28` | hold-out | 124 | 38 | 18 | 86 | 63 |
| `docs/pit98/README.md:26` | 보정용 | 27 | 15 | 8 | 12 | 4 |
| `docs/pit98/README.md:27` | 검증용 | 1 | 1 | 0 | 0 | 0 |
| `docs/pit98/README.md:28` | hold-out | 23 | 11 | 6 | 12 | 2 |
| `docs/pit_onehouse/README.md:26` | 보정용 | 27 | 16 | 7 | 11 | 7 |
| `docs/pit_onehouse/README.md:27` | hold-out2 | 57 | 30 | 15 | 27 | 11 |
| `docs/pit_onehouse/README.md:28` | 옛 검증용 | 5 | 3 | 3 | 2 | 2 |
| `docs/pit_onehouse/README.md:29` | 옛 hold-out | 32 | 18 | 4 | 14 | 7 |
| `docs/prop107/README.md:27` | 보정용 | 11 | 5 | 5 | 6 | 1 |
| `docs/prop107/README.md:28` | 검증용 | 9 | 2 | 1 | 7 | 1 |
| `docs/prop107/README.md:29` | hold-out | 13 | 6 | 5 | 7 | 2 |
| `docs/tort766/README.md:26` | 보정용 | 96 | 47 | 6 | 49 | 20 |
| `docs/tort766/README.md:27` | 검증용 | 65 | 31 | 3 | 34 | 8 |
| `docs/tort766/README.md:28` | hold-out | 76 | 25 | 0 | 51 | 20 |
| `docs/traffic3/README.md:26` | 보정용 | 22 | 14 | 6 | 8 | 4 |
| `docs/traffic3/README.md:27` | 검증용 | 19 | 12 | 4 | 7 | 4 |
| `docs/traffic3/README.md:28` | hold-out | 24 | 11 | 0 | 13 | 5 |
| `docs/vat17/README.md:27` | 보정용 | 61 | 19 | 12 | 42 | 1 |
| `docs/vat17/README.md:28` | 검증용 | 15 | 1 | 1 | 14 | 0 |
| `docs/vat21/README.md:27` | 보정용 | 9 | 5 | 2 | 4 | 0 |
| `docs/vat21/README.md:28` | 검증용 | 4 | 1 | 1 | 3 | 0 |
| `docs/vat21/README.md:29` | hold-out | 14 | 8 | 8 | 6 | 0 |
| `docs/vat26/README.md:27` | 보정용 | 36 | 16 | 12 | 20 | 7 |
| `docs/vat26/README.md:28` | 검증용 | 8 | 3 | 1 | 5 | 0 |
| `docs/vat26/README.md:29` | hold-out | 55 | 21 | 18 | 34 | 22 |
| `docs/vat29/README.md:27` | 보정용 | 28 | 12 | 10 | 16 | 0 |
| `docs/vat29/README.md:28` | 검증용 | 31 | 5 | 5 | 26 | 0 |
| `docs/vat29/README.md:29` | hold-out | 36 | 10 | 6 | 26 | 0 |
| `docs/vat3/README.md:27` | 보정용 | 7 | 1 | 0 | 6 | 0 |
| `docs/vat3/README.md:28` | 검증용 | 3 | 1 | 1 | 2 | 0 |
| `docs/vat3/README.md:29` | hold-out | 26 | 2 | 1 | 24 | 1 |
| `docs/vat6/README.md:27` | 보정용 | 29 | 7 | 7 | 22 | 11 |
| `docs/vat6/README.md:28` | 검증용 | 13 | 5 | 5 | 8 | 2 |
| `docs/vat6/README.md:29` | hold-out | 77 | 17 | 17 | 60 | 12 |
| `docs/wage36/README.md:26` | 보정용 | 35 | 17 | 4 | 18 | 8 |
| `docs/wage36/README.md:27` | 검증용 | 28 | 11 | 1 | 17 | 2 |
| `docs/wage36/README.md:28` | hold-out | 18 | 8 | 4 | 10 | 2 |
