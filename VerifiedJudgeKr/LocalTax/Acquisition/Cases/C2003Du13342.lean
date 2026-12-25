import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2004-11-25 선고 2003두13342 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-25_2003두13342.md` (sha256 `b3e9c229686bc7f5…`).
문장 대장: `docs/acq7/ledger/2003두13342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2003Du13342

namespace I1

/-!
## 쟁점 2003두13342-1 — 보정용

법원의 결론: 성립하지 않는다
[s8] 원문: "이미 제척기간이 만료되었다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼은 시효취득의 취득시기와 그에 따른 부과제척기간 만료이다. 규칙에 취득시기와 제척기간 조문이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 부동산을 취득한 시기" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "시효취득을 원인으로" -/
  f2 : w.cause = .prescription

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "20년의 점유취득시효가 완성된" -/
  a1 : w.prescriptionDone

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .prescription
    prescriptionDone := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2003Du13342
