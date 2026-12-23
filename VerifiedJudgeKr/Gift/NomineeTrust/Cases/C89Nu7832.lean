import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-04-24 선고 89누7832 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-24_89누7832.md` (sha256 `e8d1fef09d850c5b…`).
문장 대장: `docs/gift45/ledger/89누7832.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C89Nu7832

namespace I1

/-!
## 쟁점 89누7832-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "위 증여의제규정이 적용될 수 없다고 보아야 할 것이다"

**미증명** (vocab_gap): 법원이 전제한 사실은 '원고(명의자) 마음대로 원고 명의의 이전등기를 경료'했고 실질소유자인 소외 1과 합의·의사소통이 없었다는 것이다(s8). World.consent = some false는 '명의자의 승낙·의사소통 없이 실제소유자가 일방적으로 했다'는 뜻이고 Unilateral의 정의도 그 방향만 담는다. 명의자가 실제소유자 모르게 자기 이름으로 등기한 경우를 옮길 어휘가 없다. 그 필드로 옮기면 구절이 말하지 않는 것(명의자의 승낙이 없었다)을 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s7] 원문: "원고가 위 부동산을 경락받은 후 원고 자신의 이름으로 이전등기를 한 사실" -/
  f3 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 부동산의 실질소유자와 명의자가 다르다는 사정" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  exact ⟨by simp [Recorded, hf.f3], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C89Nu7832
