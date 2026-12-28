import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 1998-12-11 선고 98구21171 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_1998-12-11_98구21171.md` (sha256 `c130753c8a91ce75…`).
문장 대장: `docs/med66/ledger/98구21171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C98Gu21171

namespace I1

/-!
## 쟁점 98구21171-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s55] 원문: "의료법이 태아의 성감별 행위를 취소사유로 규정하고 있을 뿐 이를 면허정지사유에 해당한다고 규정한 바 없으므로"

**미증명** (rule_conflict): 법원은 제53조 제1항 제6호의 "이 법"에 면허취소 사유인 제19조의2가 들어가지 않는다고 보았다. 규칙은 뒤의 대법원 2001두953(법리 fetal_sex_choice)에 따라 성감별을 "이 법 위반"으로 보므로, 옮긴 인정사실에서 반대로 SuspGroundMet w가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1998. 10. 10. 원고들에게" -/
  f1 : w.dispDate = some 19981010
  /-- [s16] 원문: "의료법 규정을 위반하여 태아의 성감별 행위를 함으로써" -/
  f2 : w.ground = some .other
  /-- [s51] 원문: "의사인 원고들이 태아의 성감별 행위를 한 경우" -/
  f3 : w.fetalSex = some true
  /-- [s51] 원문: "의사인 원고들이 태아의 성감별 행위를 한 경우" -/
  f4 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19981010
    ground := some .other
    fetalSex := some true
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98구21171-2 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s59] 원문: "그 권한을 유월한 행위로서 무효라고 할 것이다"

**미증명** (rule_gap): 처분 권한의 유월과 하자의 중대·명백(무효)에 관한 법리는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "1998. 10. 10. 원고들에게" -/
  f1 : w.dispDate = some 19981010
  /-- [s16] 원문: "의료법 규정을 위반하여 태아의 성감별 행위를 함으로써" -/
  f2 : w.ground = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19981010
    ground := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C98Gu21171
