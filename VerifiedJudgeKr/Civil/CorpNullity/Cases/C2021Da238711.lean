import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2022-03-17 선고 2021다238711 (주식명의개서)

원문: precedent-kr `민사/대법원/대법원_2022-03-17_2021다238711.md` (sha256 `ac2ef0d4132aa967…`).
문장 대장: `docs/corpnull429/ledger/2021다238711.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2021Da238711

namespace I1

/-!
## 쟁점 2021다238711-1 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s32] 원문: "피고가 원고에게 명의개서절차를 이행할 의무가 있다고 판단한 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: attachment_no_bar
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 29,500주 중 7,500주를 양수하는 내용의 이 사건 주식 양도양수계약을 체결하였다" -/
  f1 : w.transferMade = some true
  /-- [s10] 원문: "주권이 발행되지 않은 피고 주식 29,500주를 보유하고 있었다" -/
  f2 : w.certIssued = some false
  /-- [s10] 원문: "피고는 1986. 12. 27. 설립된 회사이고" -/
  f3 : w.baseOn = some 19861227
  /-- [s11] 원문: "원고는 2017. 5. 4. 소외 1과 사이에서" -/
  f4 : w.transferOn = some 20170504

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 주식 양도양수계약이 통정허위표시에 해당하여 무효라고 인정하기에는 부족하다고 판단하였다" -/
  a1 : ¬ w.sham

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RegistrationDue w := by
  exact ⟨hf.f2, ⟨hf.f1, Or.inl ⟨hf.f2, Or.inl ⟨_, hf.f4, by decide⟩, Or.inl (Or.inr ⟨_, _, hf.f3, hf.f4, by decide⟩)⟩⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    certIssued := some false
    baseOn := some 19861227
    transferOn := some 20170504 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다238711-2 — 검증용(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자보다 앞선다
[s17] 원문: "소외 2 등은 주식양도로써 원고에게 대항할 수 없다고 판단하였다"

**미증명** (no_facts): 순환: 원고가 양도통지 권한을 위임받아 한 통지가 적법한 대항요건인지가 이 쟁점에서 상고이유로 다툰 점이다(s18). perfectedOn은 대항요건을 갖춘 날이므로 원고의 통지가 2017. 8. 14. 송달되었다는 문장(s14)을 그 값으로 받으면 다툰 결론을 전제로 받게 된다. 경합하는 양수인의 통지 도달이 2017. 8. 14.보다 뒤라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "소외 2 등은 2020. 9. 18. 소외 1에게서 위 29,500주를 양수한 후 양도통지 권한을 위임받아 주식양도 사실을 내용증명우편으로 통지하였고, 위 통지는 피고에게 그 무렵 송달되었다" -/
  f1 : ∃ b, w.rivalOn = some b ∧ 20200918 ≤ b

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ b, w.rivalOn = some b ∧ 20170814 < b := by
  obtain ⟨b, hb, h⟩ := hf.f1
  exact ⟨b, hb, Nat.lt_of_lt_of_le (by decide) h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivalOn := some 20200918 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다238711-3 — 검증용(사후 검증)

법원의 결론: 경합하는 양수인·압류채권자가 앞선다
[s30] 원문: "원고가 위 29,500주 중 7,500주를 양수하였다면 이 사건 주식가압류의 효력은 위 7,500주에도 미친다"

이 판결이 스스로 세운 법리로 증명함: attachment_before_notice, attachment_whole
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식가압류 결정을 받았고, 위 결정은 제3채무자인 피고에게 2017. 5. 23. 송달되었다" -/
  f1 : w.rivalOn = some 20170523
  /-- [s10] 원문: "소외 1은 주권이 발행되지 않은 피고 주식 29,500주를 보유하고 있었다" -/
  f2 : w.certIssued = some false
  /-- [s13] 원문: "피고는 소외 1에 대한 채권자로서, 3억 원을 청구금액으로 하여 위 29,500주 전부에 대하여 이 사건 주식가압류 결정을 받았고" -/
  f3 : w.rivalIsTransferee = some false
  /-- [s13] 원문: "위 29,500주 전부에 대하여 이 사건 주식가압류 결정을 받았고" -/
  f4 : w.attachedWhole = some true
  /-- [s11] 원문: "위 29,500주 중 7,500주를 양수하는 내용의 이 사건 주식 양도양수계약을 체결하였다" -/
  f5 : w.boughtFromAttached = some true
  /-- [s14] 원문: "원고는 피고에게 이 사건 주식 양도양수계약 사실을 내용증명우편으로 통지하였고, 위 통지는 피고에게 2017. 8. 14. 송달되었다" -/
  f6 : w.noticeArrivedOn = some 20170814

theorem holding (w : World) (hf : Findings w) : AttachmentReaches w := by
  exact ⟨hf.f2, hf.f3, hf.f4, hf.f5, _, _, hf.f1, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    rivalOn := some 20170523
    rivalIsTransferee := some false
    attachedWhole := some true
    boughtFromAttached := some true
    noticeArrivedOn := some 20170814 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2021Da238711
