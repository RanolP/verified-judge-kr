import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2025-11-13 선고 2022다240681 (소유권이전등기[채무자 회생 및 파산에 관한 법률 제172조 제1항에 따라 수계의 대상이 되는 소송의 범위가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-11-13_2022다240681.md` (sha256 `06a8f32374937006…`).
문장 대장: `docs/rehab152/ledger/2022다240681.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2022Da240681

namespace I1

/-!
## 쟁점 2022다240681-1 — 검증용(사후 검증)

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s30] 원문: "원고의 이 사건 소송수계신청은 위 조항에 따른 수계신청으로는 부적법하다"

**미증명** (vocab_gap): 쟁점은 계속 중인 소송이 이의채권(물품대금)에 관한 소송인지다. 소송물(소유권이전등기·기계 인도청구권)과 이의채권이 무엇인지는 사실로 있으나 이를 견주는 어휘가 없다. suitPending = some false로 받으면 다른 권리이고 사회경제적으로도 같지 않다는 법원의 판단(s28·s29)을 값 필드로 옮기는 것이어서 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s13] 원문: "제1심 계속 중이던 2020. 8. 7. 피고에 대하여 이 사건 간이회생절차가 개시되었는데" -/
  f2 : w.commence = some 20200807
  /-- [s14] 원문: "이에 대하여 피고의 법률상관리인은 이 사건 소송이 계속 중이라는 이유로 이의하였다" -/
  f3 : w.objected = some true
  /-- [s20] 원문: "월요일인 2020. 10. 19.에 채권조사기간이 만료되는데" -/
  f4 : w.examEnd = some 20201019
  /-- [s16] 원문: "이 사건 소송수계신청을 하였고" -/
  f5 : w.route = some .takeover
  /-- [s16] 원문: "2020. 11. 18. 원고는" -/
  f6 : w.routeOn = some 20201118
  /-- [s17] 원문: "2021. 4. 26. 회생계획인가결정이 내려졌고" -/
  f7 : w.confirmed = some true
  /-- [s17] 원문: "2021. 6. 10. 간이회생절차가 종결되었다" -/
  f8 : w.terminatedOn = some 20210610

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InWindow w := by
  simp only [InWindow, hf.f4, hf.f6, Before, WithinMonth]
  exact ⟨Or.inl (by decide), Or.inl (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20200807
    objected := some true
    examEnd := some 20201019
    route := some .takeover
    routeOn := some 20201118
    confirmed := some true
    terminatedOn := some 20210610 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2022Da240681
