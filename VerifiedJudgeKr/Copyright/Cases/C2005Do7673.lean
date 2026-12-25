import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-02-24 선고 2005도7673 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2006-02-24_2005도7673.md` (sha256 `4458c98f9e34b134…`).
문장 대장: `docs/copyright/ledger/2005도7673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Do7673

namespace I2

/-!
## 쟁점 2005도7673-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s13] 원문: "저작권자의 저작권을 침해하였다고 인정한 조치는 옳고"

**미증명** (no_facts): 이용행위·무허락·인식은 부분 증명된다. 사진의 저작물성도 다투어졌는데 판결문에는 "촬영방법 … 과정에서 촬영자의 개성과 창조성이 뚜렷이 반영"이라는 결론 판단만 있고 어떤 촬영 사정인지의 원자 사실이 없다. 빠진 사실: 사진의 촬영방법·구도·조명·보정의 내용.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 사진을 피고인 운영의 여행사 홈페이지에 게시할 당시" -/
  f1 : w.postedOnline
  /-- [s13] 원문: "타인의 저작물을 영리를 위하여 임의로 게시한다는 인식이 있었으므로" -/
  f2 : w.usedWithoutAsking
  /-- [s13] 원문: "영리를 위하여 임의로 게시" -/
  f3 : ¬ w.holderLicense

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .interactiveTransmission ∧ Unpermitted w .interactiveTransmission := by
  exact ⟨.posted hf.f1, .noLicense hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnline := True
    usedWithoutAsking := True
    holderLicense := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2005Do7673
