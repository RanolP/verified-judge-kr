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

이 판결이 스스로 세운 법리로 증명함: prescription_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 부동산을 취득한 시기" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "시효취득을 원인으로" -/
  f2 : w.cause = .prescription
  /-- [s8] 원문: "시효취득을 원인으로" -/
  f3 : w.timing = some .prescription
  /-- [s8] 원문: "점유개시시로부터 20년의 점유취득시효가 완성된 1991. 6. 9." -/
  f4 : w.prescriptionDay = some 19910609
  /-- [s8] 원문: "이 사건 처분일인 2002. 8. 2." -/
  f5 : w.assessedDay = some 20020802

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "20년의 점유취득시효가 완성된" -/
  a1 : w.prescriptionDone

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TimeBarred w := by
  refine ⟨19910609, 20020802, ?_, hf.f5, ?_, by decide⟩
  · simp only [AcquiredOn, hf.f3]
    exact ⟨ha.a1, hf.f4, by decide⟩
  · rw [hf.f2]
    intro h
    cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .prescription
    prescriptionDone := True
    timing := some .prescription
    prescriptionDay := some 19910609
    assessedDay := some 20020802 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2003Du13342
