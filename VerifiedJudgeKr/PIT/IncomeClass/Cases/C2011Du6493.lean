import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2013-09-13 선고 2011두6493 (양도소득세 경정거부처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-13_2011두6493.md` (sha256 `6e85d803dc2cd273…`).
문장 대장: `docs/pit20/ledger/2011두6493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2011Du6493

namespace I1

/-!
## 쟁점 2011두6493-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s15] 원문: "원심의 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: timber_with_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 임야 지상의 수목" -/
  f1 : w.transferred = some .landWithTimber

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 임업을 사업으로 영위하는 과정에서 양도된 것이 아니라" -/
  a1 : ¬ w.silvicultureBusiness
  /-- [s14] 원문: "원고가 수목을 별도의 거래 목적물로 삼았다고 볼 수 없는" -/
  a2 : ¬ w.separateTradeObject

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CapitalGain w := by
  exact ⟨hf.f1, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferred := some .landWithTimber }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2011Du6493
