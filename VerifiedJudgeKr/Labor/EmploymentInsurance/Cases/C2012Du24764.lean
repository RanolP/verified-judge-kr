import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2014-07-24 선고 2012두24764 (직업능력개발훈련인정취소및3개월인정제한등취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-07-24_2012두24764.md` (sha256 `2d1a4c4d0498b78b…`).
문장 대장: `docs/empins70/ledger/2012두24764.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2012Du24764

namespace I1

/-!
## 쟁점 2012두24764-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s18] 원문: "‘거짓이나 그 밖의 부정한 방법으로 훈련비용을 받은 경우’라거나 구 직능개발법에서 정한 제재처분 사유인 ‘인정받은 내용을 위반하여 직업능력개발훈련을 실시한 경우’라고 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: trained_misreported
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 훈련과정에 관한 훈련비용 4,753,700원을 지원한 사실" -/
  f1 : w.program = .training
  /-- [s8] 원문: "피고가 2010. 10. 28. 원고에게 위 2009. 11. 9.자 훈련실시신고 및 2009. 11. 16.자 수료자보고를 근거로 이 사건 훈련과정에 관한 훈련비용 4,753,700원을 지원한 사실" -/
  f2 : w.recipient = some .self
  /-- [s8] 원문: "훈련비용 4,753,700원을 지원한 사실" -/
  f3 : w.grossPaid = some 4753700
  /-- [s8] 원문: "피고가 2010. 10. 28. 원고에게" -/
  f4 : w.receivedFrom = some 20101028
  /-- [s8] 원문: "피고가 2010. 10. 28. 원고에게" -/
  f5 : w.receivedTo = some 20101028
  /-- [s8] 원문: "이 사건 훈련과정을 인정받은 내용대로 실시한 사실, ② 그런데 이 사건 훈련과정 실시 전후로 그에 관한 훈련실시신고 및 수료자보고를 하지 못한" -/
  f6 : w.reqFact = some .trainedMisreported
  /-- [s8] 원문: "부정수급액의 반환" -/
  f7 : w.measure = .refundFraud

theorem holding (w : World) (hf : Findings w) : NoFraud w ∧ NoGround w ∧ NoGround { w with measure := .withhold } ∧ NoGround { w with measure := .levy } := by
  have h : NoFraud w := Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f6⟩)))
  refine ⟨h, ?_, ?_, ?_⟩
  · simp only [NoGround, hf.f7]; exact Or.inl h
  · exact Or.inl h
  · exact Or.inl h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .training
    recipient := some .self
    grossPaid := some 4753700
    receivedFrom := some 20101028
    receivedTo := some 20101028
    reqFact := some .trainedMisreported
    measure := .refundFraud }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2012Du24764
