import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2020-03-02 선고 2019다243420 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2020-03-02_2019다243420.md` (sha256 `1d63ce2322b83bff…`).
문장 대장: `docs/rehab152/ledger/2019다243420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2019Da243420

namespace I1

/-!
## 쟁점 2019다243420-1 — 보정용

법원의 결론: 공익채권이다
[s15] 원문: "원고가 구하는 2017. 5. 26.자 1,499,300원의 물품대금채권은 채무자회생법 제179조 제1항 제8호의2에서 정한 공익채권에 해당한다"

**미증명** (no_facts): 기간 요건은 공급일과 신청일에서 증명된다. 그러나 물건이 "계속적이고 정상적인 영업활동으로" 공급된 것이라는 인정사실이 판결문에 없다(법리 문장과 제8호의2에 해당한다는 결론 문장에만 나온다). 결론 문장에서 이 요건을 꺼내 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채무자회생법 제179조 제1항 제8호의2" -/
  f1 : w.act = .drba
  /-- [s14] 원문: "피고의 회생절차개시신청일인 2017. 6. 15." -/
  f2 : w.petition = some 20170615
  /-- [s12] 원문: "그 전에 공급한 2017. 5. 26.자 1,499,300원의 물품대금채권" -/
  f3 : w.supplyOn = some 20170526

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ordinarySupply = some true → Supply20 w := by
  intro h
  simp only [Supply20, hf.f1, h, hf.f2, hf.f3, Before]
  exact ⟨trivial, trivial, by decide, by decide, Or.inl (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    petition := some 20170615
    supplyOn := some 20170526 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019다243420-2 — 보정용

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s23] 원문: "회생절차에서 신고한 내용대로 확정되어 회생채권자표에 기재됨으로써 소의 이익이 없어 부적법하게 되었다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "회생채권으로 신고하였고 피고가 이를 그대로 시인함에 따라 그 내용이 신고한 내용대로 확정되어 회생채권자표에 기재된 사실" -/
  f1 : w.objected = some false
  /-- [s22] 원문: "원고는 피고에 대한 회생절차에서 2017. 5. 22.자 464,200원의 물품대금채권을 회생채권으로 신고하였고" -/
  f2 : ∃ d, w.filedOn = some d
  /-- [s22] 원문: "2017. 5. 22.자 464,200원의 물품대금채권" -/
  f3 : w.tax = false
  /-- [s22] 원문: "2017. 5. 22.자 464,200원의 물품대금채권" -/
  f4 : w.cause = some .contract
  /-- [s22] 원문: "2017. 5. 22.자 464,200원의 물품대금채권" -/
  f5 : w.causeOn = some 20170522
  /-- [s14] 원문: "피고의 회생절차개시신청일인 2017. 6. 15." -/
  f6 : ∃ s, w.commence = some s ∧ 20170615 ≤ s

theorem holding (w : World) (hf : Findings w) : RouteBad w := by
  obtain ⟨s, hs, hle⟩ := hf.f6
  refine ⟨Or.inr (Or.inr (Or.inr hf.f2)), ?_, hf.f3, not_route_of_no_objection w hf.f1⟩
  simp only [Rehab118, hf.f4, CauseBefore, hf.f5, hs]
  exact Or.inl (Nat.lt_of_lt_of_le (by decide) hle)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    objected := some false
    filedOn := some 20170901
    cause := some .contract
    causeOn := some 20170522
    commence := some 20170701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RehabFiling.Cases.C2019Da243420
