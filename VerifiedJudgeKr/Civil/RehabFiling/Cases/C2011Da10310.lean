import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2011-05-26 선고 2011다10310 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2011-05-26_2011다10310.md` (sha256 `3852b84b825336ec…`).
문장 대장: `docs/rehab152/ledger/2011다10310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2011Da10310

namespace I1

/-!
## 쟁점 2011다10310-1 — 보정용

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s10] 원문: "회생채권의 확정을 구하는 이 사건 소를 제기한 것은 부적법하다"

이 판결이 스스로 세운 법리로 증명함: no_new_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s9] 원문: "이 사건 회생절차개시결정이 2009. 1. 16. 있었고" -/
  f2 : w.commence = some 20090116
  /-- [s9] 원문: "피고는 2009. 8. 24. 열린 이 사건 회생절차의 특별조사기일에서" -/
  f3 : w.examEnd = some 20090824
  /-- [s9] 원문: "원고가 회생채권으로 신고한 위 물품대금 채권에 대하여 이의를 한 사실" -/
  f4 : w.objected = some true
  /-- [s9] 원문: "회생채권이 있음을 확정한다는 청구로 변경한 사실" -/
  f5 : w.route = some .confirmSuit
  /-- [s9] 원문: "회생절차개시 전에 생긴 물품대금" -/
  f6 : w.cause = some .contract
  /-- [s9] 원문: "회생절차개시 전에 생긴 물품대금" -/
  f7 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.causeOn = none
  /-- [s9] 원문: "물품대금 채권" -/
  f9 : w.tax = false
  /-- [s9] 원문: "원고가 회생채권으로 신고한 위 물품대금 채권" -/
  f10 : ∃ d, w.filedOn = some d

theorem holding (w : World) (hf : Findings w) : RouteBad w := by
  refine ⟨Or.inr (Or.inr (Or.inr hf.f10)), ?_, hf.f9, ?_⟩
  · simp [Rehab118, CauseBefore, hf.f6, hf.f7, hf.f8]
  · rintro ⟨_, h⟩
    simp [hf.f1, hf.f5] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20090116
    examEnd := some 20090824
    objected := some true
    route := some .confirmSuit
    cause := some .contract
    causeBefore := some true
    causeOn := none
    tax := false
    filedOn := some 20090601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2011Da10310
