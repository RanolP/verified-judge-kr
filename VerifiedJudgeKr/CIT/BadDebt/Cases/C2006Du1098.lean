import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2008-07-10 선고 2006두1098 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-10_2006두1098.md` (sha256 `9b2c6ec91442be57…`).
문장 대장: `docs/cit34/ledger/2006두1098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2006Du1098

namespace I3

/-!
## 쟁점 2006두1098-3 — 보정용

법원의 결론: 과세처분이 위법하다
[s36] 원문: "원고의 이 사건 채권은 1995 사업연도의 대손금에 해당한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "1995. 1.경 채무자인 연방여행사 주식회사" -/
  f1 : w.ground = .insolvency
  /-- [s36] 원문: "원고가 대손금으로 계상하여 손금처리한 1995 사업연도" -/
  f2 : w.booked = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "사업폐지로 인하여 그 회수가 객관적으로 불가능하였다" -/
  a1 : w.confirmedUncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LossBody w := by
  refine ⟨?_, Or.inr hf.f2⟩
  simp only [GroundMet, hf.f1]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    booked := true
    confirmedUncollectible := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.BadDebt.Cases.C2006Du1098
