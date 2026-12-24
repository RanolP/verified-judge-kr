import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2022-12-01 선고 2019두48905 (덤핑방지관세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-12-01_2019두48905.md` (sha256 `c509f4f296ccb03a…`).
문장 대장: `docs/adm19/ledger/2019두48905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2019Du48905

namespace I1

/-!
## 쟁점 2019두48905-1 — 검증용(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s26] 원문: "이 사건 시행규칙은 항고소송의 대상이 될 수 없고"

이 판결이 스스로 세운 법리로 증명함: rate_rule
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "덤핑방지관세율을 규정하는 기획재정부령 제498호" -/
  f1 : w.act = some .dutyRateRule
  /-- [s12] 원문: "일본에서 공기압 전송용 밸브를 생산하여 우리나라에 수출하고 있다" -/
  f2 : w.plaintiffExporter = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "이 사건 시행규칙은 덤핑물품의 수출 또는 수입행위를 규제하거나 외국 수출자와 국내 수입자 사이의 덤핑물품에 관한 법률관계를 규율하지 않는다" -/
  a1 : ¬ w.regulatesTrade

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  exact .noDirectEffect (.tariffRateRule hf.f1 hf.f2 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .dutyRateRule
    plaintiffExporter := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2019Du48905
