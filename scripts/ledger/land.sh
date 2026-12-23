#!/bin/sh
# land.sh <영역> [워크플로 출력 파일] : 마무리 → 빌드 → 커밋 → 푸시
set -e
cd /home/user/verified-judge-kr
export PATH=/home/user/lean/lean-4.15.0-linux/bin:$PATH PRECEDENT_KR=/home/user/legalize-kr/precedent-kr
a=$1
if [ -n "$2" ]; then python3 - "$a" "$2" <<'PY'
import json,sys
r=json.load(open(sys.argv[2])).get('result') or {}
g=r.get('vocabulary_gaps') or []
open(f'docs/{sys.argv[1]}/ledger_gaps.txt','w').write('작업자가 적은 어휘·규칙 공백(정리 전 원자료).\n\n'+'\n'.join('- '+x.replace('\n',' ') for x in g)+'\n')
print('failed_batches',r.get('failed_batches'),'error',r.get('error'))
PY
fi
python3 scripts/ledger/finalize.py $a
if ! lake build > /tmp/claude-0/s/953254418520/scratchpad/build_$a.log 2>&1; then grep -v "^⚠\|^✔\|^ℹ" /tmp/claude-0/s/953254418520/scratchpad/build_$a.log | head -40; echo BUILD FAILED; exit 1; fi
python3 - $a <<'PY'
import json,sys,subprocess
a=sys.argv[1]
m=json.load(open('docs/ledger_areas.json'))['areas'][a]
s=json.load(open(f'docs/{a}/ledger_summary.json'))['sets']; o=json.load(open(f'docs/{a}/old_results.json'))
lines=[]
for k,v in s.items():
    lines.append(f"{k}: 쟁점 {v.get('issues',0)}, 옛 재현 {o.get(k,{}).get('calibrated')}, 증명됨 {v.get('proved',0)}, 판단 전제 없이 {v.get('proved_pure',0)}, 판단 전제 수 {v.get('assessments',0)}, 요건 일부 {v.get('proved_weak',0)}, 미증명 {v.get('unproved',0)}")
msg=f"{a}: 판결문 문장 → 명제 → theorem 구조로 이전\n\n"+"\n".join(lines)+"\n\n옛 by decide 판례 파일과 TSV를 지웠다. 새 수치는 사후 검증이고, 에이전트가 옮긴 명제는 사람 검토 전이다.\n\nCo-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_01JQLVoPTQ6hUr2sB2S9ATQq"
subprocess.run(['git','add','-A',m['lean_dir'],f'docs/{a}','VerifiedJudgeKr.lean','docs/ledger_progress.md','scripts/ledger'],check=True)
subprocess.run(['git','commit','-q','-m',msg],check=True)
print("\n".join(lines))
PY
git push -q origin claude/sweet-heisenberg-fr52pz && git log --oneline | head -1
