import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2000-04-19 선고 2000구4834 (의사면허취소처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2000-04-19_2000구4834.md` (sha256 `76d19b5362ce0812…`).
문장 대장: `docs/med66/ledger/2000구4834.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2000Gu4834

namespace I1

/-!
## 쟁점 2000구4834-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s21] 원문: "구 의료법이 적용되어야 하므로 결국 원고가 파산선고를 받았음을 이유로 의사면허취소처분을 할 것인지 여부는 피고의 재량에 달려 있다"

**미증명** (rule_conflict): 이 법원은 파산선고가 확정된 때의 구 의료법을 적용해 임의적 취소사유(MayRevoke)로 보았다. 규칙은 상급심 2001두274의 법리에 따라 처분일(2000. 2. 2.)의 개정법을 적용하므로 파산을 필요적 취소사유(MustRevoke)로만 본다. 이 판결의 결론은 상급심에서 뒤집혔다. 처분 때 복권되지 않았다는 사실을 따로 인정한 문장이 없어(면책신청을 한 상태라고만 적었다) MustRevoke도 이 판결의 사실만으로는 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 2000. 2. 2." -/
  f1 : w.dispDate = some 20000202
  /-- [s14] 원문: "1999. 9. 4. 같은 법원으로부터 파산선고를 받았고" -/
  f2 : w.bankruptOn = some 19990904

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, w.dispDate = some d ∧ Known w.bankruptOn (· ≤ d) := by
  exact ⟨20000202, hf.f1, 19990904, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20000202
    bankruptOn := some 19990904 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000구4834-2 — 보정용

법원의 결론: 재량권을 일탈·남용했다
[s28] 원문: "그 재량권의 범위를 일탈하거나 남용하였다고 할 것이다"

**미증명** (rule_gap): 재량권 일탈·남용(재량행위인지 포함)은 규칙이 다루지 않는다. 법원은 기속행위로 알고 재량판단을 하지 않은 것 자체도 위법이라고 했다(s22). 상급심은 기속행위라고 보아 결론을 뒤집었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고는 2000. 2. 2." -/
  f1 : w.dispDate = some 20000202
  /-- [s14] 원문: "1999. 9. 4. 같은 법원으로부터 파산선고를 받았고" -/
  f2 : w.bankruptOn = some 19990904

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20000202
    bankruptOn := some 19990904 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2000Gu4834
