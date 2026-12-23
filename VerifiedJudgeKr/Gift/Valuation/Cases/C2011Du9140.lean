import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2012-05-24 선고 2011두9140 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-24_2011두9140.md` (sha256 `c73032c627379123…`).
문장 대장: `docs/inh60/ledger/2011두9140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2011Du9140

namespace I1

/-!
## 쟁점 2011두9140-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s21] 원문: "이 사건 각 증여세 부과처분이 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "비상장법인인 소외 1 회사의 주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s14] 원문: "보충적 평가방법에 따라 소외 1 회사 주식의 1주당 가액을 14,495원으로 산정한 다음, 이를 기초로 증여재산가액을 산출하여 이 사건 각 증여세 부과처분을 한 사실" -/
  f3 : w.method = .supplementary
  /-- [s14] 원문: "이 사건 각 증여세 부과처분을 한 사실" -/
  f4 : w.cause = .gift

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "상증세법 시행령 제56조 제1항 제1호의 가액에 의하는 것이 불합리하다고 인정되는 이상 이에 의하여 ‘1주당 최근 3년간의 순손익액의 가중평균액’을 산정할 수 없다" -/
  a1 : ¬ w.suppApplied

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  exact not_lawful_supp_of_misapplied hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary
    cause := .gift }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2011Du9140
