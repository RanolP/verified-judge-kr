import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2010-01-28 선고 2007두14190 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두14190.md` (sha256 `acfb2ef9147cbfab…`).
문장 대장: `docs/vat26/ledger/2007두14190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2007Du14190

namespace I2

/-!
## 쟁점 2007두14190-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s17] 원문: "부가가치세 면제대상이 아닌 과세대상이라고 할 것이다"

**미증명** (rule_gap): 자격시험 시행이 시행령 제30조의 '지식·기술 등을 가르치는 것'이 아니라는 점이 다툼인데, 이를 정하는 일반 기준이 없다. 그 판단 하나를 전제로 받거나 활동 분류에 넣으면 순환·공허가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 IT 교육과정과는 별개로 응시생으로부터 소정의 응시료를 받고 이 사건 시험을 시행하여 온 사실" -/
  f1 : w.activity = .certificationExam

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "필수적으로 부수되는 용역’을 공급한 것으로 보기도 어려우므로" -/
  a1 : ¬ w.necessarilyIncidental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .certificationExam }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2007Du14190
