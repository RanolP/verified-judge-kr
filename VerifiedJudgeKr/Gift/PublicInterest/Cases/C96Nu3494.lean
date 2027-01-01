import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1997-06-13 선고 96누3494 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누3494.md` (sha256 `b751c6d5a86713cb…`).
문장 대장: `docs/gift48/ledger/96누3494.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C96Nu3494

namespace I1

/-!
## 쟁점 96누3494-1 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s9] 원문: "원심의 이와 같은 사실인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: recognition_suffices, retro_extension
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사업추진 기간을 1992. 8. 9.부터 1994. 8. 8.까지로 연장한다는 취지의 승인" -/
  f1 : w.ministerRecognized = some true
  /-- [s9] 원문: "소관 세무서장에게 보고하지 아니하였다 하더라도 증여세 부과대상에서 제외된다고 판단하였는바, 기록과 앞에서 살펴본 법리에 비추어 보면 원심의 이와 같은 사실인정과 판단은 옳고, 주무부장관이 사용기간을 사용기간 도과 이전으로 소급하여 연장하여 준 이상 연장승인신청을 사용기간 도과 후에 하였다고" -/
  f3 : w.extDisputes = [.notReported, .lateApplication]
  /-- [s9] 원문: "주무부장관이 사용기간을 사용기간 도과 이전으로 소급하여 연장하여 준" -/
  f4 : w.recognizedRetro = some true
  /-- [s9] 원문: "토지와 현금 등을 출연하여 1990. 9. 3. 설립등기를 마친" -/
  f5 : ∃ d, w.donationDate = some d ∧ d ≤ 19900903

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "연장승인한 사업추진 기간 내에 출연받은 재산을 전부 출연목적에 사용하였으므로" -/
  a1 : w.usedWithinRecognized = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RecognitionStands w := by
  obtain ⟨d, hd, hle⟩ := hf.f5
  refine ⟨⟨⟨d, hd, Nat.lt_of_le_of_lt hle (by decide)⟩, hf.f1, ha.a1⟩, by simp [hf.f3], ?_⟩
  intro o ho
  rw [hf.f3] at ho
  simp at ho
  rcases ho with rfl | rfl
  · trivial
  · exact hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ministerRecognized := some true
    usedWithinRecognized := some true
    extDisputes := [.notReported, .lateApplication]
    recognizedRetro := some true
    donationDate := some 19900903 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C96Nu3494
