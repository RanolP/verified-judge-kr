import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2013-06-13 선고 2011두7175 (근로자직업능력개발법등 위반에 대한 행정 처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-06-13_2011두7175.md` (sha256 `734f8eb93a6e2e3b…`).
원심: 서울고등법원 2011-02-16 선고 2010누29774, precedent-kr `일반행정/하급심/서울고등법원_2011-02-16_2010누29774.md` (sha256 `4631ba08b5db8d78…`).
문장 대장: `docs/empins70/ledger/2011두7175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2011Du7175

namespace I1

/-!
## 쟁점 2011두7175-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s17] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 다툰 처분은 전 과정 3개월 위탁제한이다. 법원은 부정하게 받은 훈련비용이 100만 원에 못 미쳐 위탁제한 대상이 아니라고 했다. `Measure`에 위탁제한이 없고, 위탁제한의 금액 하한(옛 직업능력개발법 제16조 제3항, 시행령 제13조의2)을 말할 필드도 규칙도 없다. 부정수급액이 100만 원 미만이라는 점은 다툰 점이어서 전제로 받을 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "훈련비용을 지급받은 사실" -/
  f1 : w.recipient = some .self
  /-- [s14] 원문: "대리출석을 하게 하여 출석한 것으로 처리하고 그에 기초하여 훈련비용을 지급받은 사실" -/
  f2 : w.act = some .falseEntry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Deceptive w := by
  exact ⟨by simp [Addressee, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    act := some .falseEntry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두7175-2 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s32] 원문: "지급제한 처분 및 이를 전제로 한 반환명령은 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: contractor_not_target
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2011-02-16 선고 2010누29774 · a79] 원문: "직업능력 개발사업 1년 간 지급제한"
  상급심에서 파기·배척되지 않음: 처분 목록의 내용이다. 다툼 없는 처분 경위이고, 대법원은 처분의 적법 여부만 판단했으며 이 부분을 파기하지 않았다. -/
  f1 : w.banMonths = some 12
  /-- [원심 서울고등법원 2011-02-16 선고 2010누29774 · a79] 원문: "127,716,260원 반환을 명하는 처분을 하였다"
  상급심에서 파기·배척되지 않음: 처분 목록의 내용이다. 다툼 없는 처분 경위이고, 대법원은 처분의 적법 여부만 판단했으며 이 부분을 파기하지 않았다. -/
  f2 : w.ordered = some 127716260
  /-- [원심 서울고등법원 2011-02-16 선고 2010누29774 · a20] 원문: "2010. 2. 22."
  상급심에서 파기·배척되지 않음: 처분 목록의 내용이다. 다툼 없는 처분 경위이고, 대법원은 처분의 적법 여부만 판단했으며 이 부분을 파기하지 않았다. -/
  f3 : w.disposedOn = some 20100222
  /-- [s32] 원문: "고용보험기금 지원사업에 대한 지급제한 처분" -/
  f4 : w.measure = .withhold
  /-- [s14] 원문: "훈련과정(이하 ‘이 사건 훈련과정’이라 한다)을 위탁받아 직업능력개발 훈련을 함에 있어" -/
  f5 : w.recipient = some .contractor
  /-- [s32] 원문: "구 고용보험법 제35조 제1항에 규정된 제재처분" -/
  f6 : w.art35Old = some true

theorem holding (w : World) (hf : Findings w) : NoGround w ∧ NoGround { w with measure := .refundInBan } := by
  have h : NoFraud w := Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f5, hf.f6⟩)))
  refine ⟨?_, ?_⟩
  · simp only [NoGround, hf.f4]; exact Or.inl h
  · exact Or.inl h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    banMonths := some 12
    ordered := some 127716260
    disposedOn := some 20100222
    measure := .withhold
    recipient := some .contractor
    art35Old := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두7175-3 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s39] 원문: "이 부분 반환명령 및 추가징수처분을 전부 취소할 수밖에 없다"

**미증명** (vocab_gap): 법원은 위탁계약이 해지된 자에 대한 반환명령·추가징수가 재량행위이고(s35), 9월 훈련비용까지 부정수급액에 넣은 사실오인이 재량권 일탈·남용이라고 했다(s39). `Program`에 위탁훈련 비용이 없다. `.training`으로 옮기면 규칙이 반환을 기속행위(`Mandatory`)로 보아 s35와 어긋난다. 순환: 9월분이 정당하게 받은 금액이라는 점과 재량권 일탈·남용은 다툰 점에 대한 법원의 결론이어서 `legitPaid`나 `w.abuse`를 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "훈련비용을 지급받은 사실" -/
  f1 : w.recipient = some .self
  /-- [s14] 원문: "대리출석을 하게 하여 출석한 것으로 처리하고 그에 기초하여 훈련비용을 지급받은 사실" -/
  f2 : w.act = some .falseEntry
  /-- [원심 서울고등법원 2011-02-16 선고 2010누29774 · a88] 원문: "해당 금액 반환을 명하였다"
  상급심에서 파기·배척되지 않음: 처분 목록의 내용이다. 다툼 없는 처분 경위이고, 대법원은 처분의 적법 여부만 판단했으며 이 부분을 파기하지 않았다. 같은 문장이 금액을 1,093,480원으로 적었다. -/
  f3 : w.ordered = some 1093480

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Addressee w ∧ Deceptive w := by
  exact ⟨by simp [Addressee, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .self
    act := some .falseEntry
    ordered := some 1093480 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.EmploymentInsurance.Cases.C2011Du7175
