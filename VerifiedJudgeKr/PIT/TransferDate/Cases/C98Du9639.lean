import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2000-02-08 선고 98두9639 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-08_98두9639.md` (sha256 `070e0b11d4ce6414…`).
문장 대장: `docs/pit98/ledger/98두9639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C98Du9639

namespace I2

/-!
## 쟁점 98두9639-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s13] 원문: "이 사건 토지의 양도는 연불조건부 양도에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: delivery_possible, due_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제51조 제6항" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제53조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14083
  /-- [s9] 원문: "1993. 8. 2. 소외인과 사이에 '매매협정'이라는 명칭으로 이 사건 토지에 관한 매매계약을 체결" -/
  f3 : w.contract = some 19930802
  /-- [s9] 원문: "제1차 중도금 4,000,000,000원은 1993. 9. 2.까지, 제2차 중도금 1,000,000,000원은 1994. 8. 2.까지 현금으로 각 지급받기로 하고, 잔금 2,888,000,000원은 1996. 4. 2.까지" -/
  f4 : w.nInst = some 3
  /-- [s9] 원문: "잔금 2,888,000,000원은 1996. 4. 2.까지" -/
  f5 : w.lastDue = some 19960402
  /-- [s9] 원문: "1993. 8. 3. 제1차 중도금 4,000,000,000원을 각 지급받고" -/
  f6 : w.firstPart = some 19930803
  /-- [s9] 원문: "1995. 6. 20. 원고들에게 나머지 잔금 2,588,000,000원을 지급한 사실" -/
  f7 : w.paid = some 19950620
  /-- [s13] 원문: "이 사건 토지의 양도는" -/
  f8 : w.acquisition = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 매매협정 체결일 이후 매수인인 소외인이 이 사건 토지의 사용권을 가진다고 약정하였으니 같은 날 이 사건 토지의 인도가 가능하였다고 볼 것" -/
  a1 : w.delivery = some 19930802

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : At w .firstPart := by
  have hN : NewAct w 19930803 := newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)
  have hI : Installment w 19930803 := ⟨hN, Or.inl ⟨Or.inl (by simp [decreeLacks, hf.f2]), by simp [InstCount, hf.f4], by simp [InstSpan, ha.a1, hf.f5]⟩⟩
  exact (Timing.instFirst 19930803 (Or.inl (by simp [decreeLacks, hf.f2])) hI hf.f6).toAt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083
    contract := some 19930802
    nInst := some 3
    lastDue := some 19960402
    firstPart := some 19930803
    paid := some 19950620
    delivery := some 19930802 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C98Du9639
