import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2017-06-29 선고 2016다221887 (가액반환등)

원문: precedent-kr `민사/대법원/대법원_2017-06-29_2016다221887.md` (sha256 `55a8efb4cfd8cfbd…`).
문장 대장: `docs/rehab152/ledger/2016다221887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2016Da221887

namespace I1

/-!
## 쟁점 2016다221887-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s14] 원문: "수급인인 원고는 이행한 부분에 대한 하도급공사대금 채권을 가지는데 이는 회생채권이므로, 이에 대하여 회생절차에 의하지 않고 직접 이행의 소를 제기하는 것은 부적법하다고 판단하였다"

**미증명** (no_facts): 하도급계약 체결이나 기성 공사가 회생절차개시 전이라는 사실 구절과 날짜가 없다. "주요한 발생원인이 회생절차개시 전에 이미 갖추어져 있다"([s12])는 일반 법리이자 이 쟁점의 결론이어서 causeBefore로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "하도급공사대금 채권" -/
  f1 : w.cause = some .contract
  /-- [s14] 원문: "피고가 이 사건 하도급계약을 미이행쌍무계약으로 해제함에 따라" -/
  f2 : w.trusteeRescinded = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .contract
    trusteeRescinded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2016Da221887
