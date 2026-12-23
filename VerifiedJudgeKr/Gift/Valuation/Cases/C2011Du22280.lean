import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2013-11-14 선고 2011두22280 (법인세부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-14_2011두22280.md` (sha256 `d38625008462da31…`).
문장 대장: `docs/inh60/ledger/2011두22280.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2011Du22280

namespace I1

/-!
## 쟁점 2011두22280-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "이 사건 처분이 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "비상장법인인 오덱 주식회사" -/
  f2 : w.asset = .unlistedShare
  /-- [s14] 원문: "피고가 비상장법인인 오덱 주식회사가 조특법 제4조 및 제9조에 따라 설정하였다가 균등하게 환입한 이 사건 준비금의 환입액을 가산하여 위 회사 주식의 1주당 순손익가치를 산정한 다음, 그에 기초하여 계산한 위 회사 주식의 1주당 가액을 기준으로" -/
  f3 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "조특법 제4조 및 제9조의 준비금 환입액을 각 사업연도 소득에 가산하여 1주당 순손익가치 산정의 기초가 되는 ‘순손익액’을 산정하는 것은 허용되지 않는다" -/
  a1 : ¬ w.suppApplied

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  exact not_lawful_supp_of_misapplied hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2011Du22280
