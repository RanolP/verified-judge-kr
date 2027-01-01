import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2014-06-26 선고 2013다17971 (어음금)

원문: precedent-kr `민사/대법원/대법원_2014-06-26_2013다17971.md` (sha256 `7e32ecb6745aafc1…`).
문장 대장: `docs/rehab152/ledger/2013다17971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Da17971

namespace I1

/-!
## 쟁점 2013다17971-1 — 보정용

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s14] 원문: "회생절차에서 신고한 내용대로 확정되어 회생채권자표에 기재됨으로써 소의 이익이 없어 부적법하게 되었고"

이 판결이 스스로 세운 법리로 증명함: settled_moot
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s12] 원문: "원심판결 선고 후 소외 회사에 대한 회생절차가 개시됨에 따라 원고는 이 사건 소로 구하는 위 어음금 200억 원과 이에 대한 지연손해금 채권을 회생채권으로 신고하였고" -/
  f2 : w.suitPending = some true
  /-- [s12] 원문: "어음금 200억 원의 채권에 대하여는 이의가 없었고" -/
  f3 : w.objected = some false
  /-- [s12] 원문: "어음금 200억 원" -/
  f4 : w.cause = some .note
  /-- [s12] 원문: "원심판결 선고 후 소외 회사에 대한 회생절차가 개시됨에 따라 원고는 이 사건 소로 구하는 위 어음금 200억 원" -/
  f5 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.causeOn = none
  /-- [s12] 원문: "어음금 200억 원" -/
  f7 : w.tax = false
  /-- [s12] 원문: "위 어음금 200억 원과 이에 대한 지연손해금 채권을 회생채권으로 신고하였고" -/
  f8 : ∃ d, w.filedOn = some d

theorem holding (w : World) (hf : Findings w) : RouteBad w := by
  refine ⟨Or.inr (Or.inr (Or.inr hf.f8)), ?_, hf.f7, not_route_of_no_objection w hf.f3⟩
  simp [Rehab118, CauseBefore, hf.f4, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    suitPending := some true
    objected := some false
    cause := some .note
    causeBefore := some true
    filedOn := some 20130601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Da17971
