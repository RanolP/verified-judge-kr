import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-02-08 선고 2006다70516 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2007-02-08_2006다70516.md` (sha256 `930a64749b5fd650…`).
문장 대장: `docs/lease3/ledger/2006다70516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2006Da70516

namespace I1

/-!
## 쟁점 2006다70516-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "같은 취지의 원심 판단은 옳고"

**미증명** (no_facts): 판결문은 일반 법리(s7)와 '같은 취지의 원심 판단은 옳'다는 문장(s8)뿐이고 이 사건의 인정사실이 없다. OppRequisites에 필요한 임대차계약, 인도일, 주민등록일, 상대방과 그 권리 취득일을 말하는 구절이 하나도 없다. 지번만 적은 주민등록에 공시 효력이 있다는 판단도 일반론으로만 적혀 있어 이 사건의 날짜에 대한 regPublic으로 옮길 수 없다.
-/

end I1

end VJK.Civil.Lease.Cases.C2006Da70516
