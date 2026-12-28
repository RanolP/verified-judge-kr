import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1976-12-02 선고 76노1714 (특정범죄가중처벌등에관한법률위반·뇌물수수피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1976-12-02_76노1714.md` (sha256 `ccd7f073e578c32f…`).
문장 대장: `docs/agg3/ledger/76노1714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C76No1714

namespace I1

/-!
## 쟁점 76노1714-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s21] 원문: "특정범죄가중처벌등에 관한 법률 제2조 1항 2호를 적용하였음은 정당하고"

**미증명** (no_facts): 순환: 피고인 1은 각 범죄가 포괄일죄가 아니라 독립된 범죄라고 다투었으므로 singleIntent·sameMethod를 전제로 받지 않는다. 또 합산수회액은 50만 원 이상이라고만 했고 행위별·합계 액수와 행위일을 말한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "특정범죄가중처벌등에 관한 법률 제2조 1항 2호" -/
  f1 : w.law = .bribe
  /-- [s38] 원문: "형법 제129조 1항" -/
  f2 : w.base = some .bribery
  /-- [s20] 원문: "각 포괄적 1죄를 구성하므로 그 포괄적 1죄의 합산수회액" -/
  f3 : w.multi = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원심이 판시한 본건 각 범죄사실을 충분히 인정 할 수 있으므로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some true
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 76노1714-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s21] 원문: "특정범죄가중처벌등에 관한 법률 제2조 1항 2호를 적용하였음은 정당하고"

**미증명** (no_facts): 포괄일죄라는 결론만 있고 범의의 단일성·방법의 동종성을 말한 구절이 없다. 합산수회액은 50만 원 이상이라고만 했고 행위별·합계 액수와 행위일(인용된 원심의 한 행위를 "동년 2.28"로 고친 것뿐)을 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "특정범죄가중처벌등에 관한 법률 제2조 1항 2호" -/
  f1 : w.law = .bribe
  /-- [s38] 원문: "형법 제129조 1항" -/
  f2 : w.base = some .bribery
  /-- [s20] 원문: "각 포괄적 1죄를 구성하므로 그 포괄적 1죄의 합산수회액" -/
  f3 : w.multi = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원심이 판시한 본건 각 범죄사실을 충분히 인정 할 수 있으므로" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some true
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C76No1714
