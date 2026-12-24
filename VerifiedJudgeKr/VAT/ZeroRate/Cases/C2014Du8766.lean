import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2016-01-14 선고 2014두8766 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-14_2014두8766.md` (sha256 `1a812bd48d4b85a1…`).
문장 대장: `docs/vat21/ledger/2014두8766.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2014Du8766

namespace I1

/-!
## 쟁점 2014두8766-1 — 검증용(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s15] 원문: "이러한 원심의 판단은 앞서 본 규정과 법리에 따른 것으로서"

이 판결이 스스로 세운 법리로 증명함: overseas_core
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 제공한 이 사건 용역의 중요하고 본질적인 부분이 국외에서 이루어진 것으로 보아" -/
  a1 : w.coreAbroad

theorem holding (w : World) (ha : Assessments w) : ZeroRated w := by
  have h : OverseasService w := Or.inr ha.a1
  simp [ZeroRated, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    coreAbroad := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2014Du8766
