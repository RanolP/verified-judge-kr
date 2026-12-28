import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1992-07-28 선고 91누12455 (한의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-07-28_91누12455.md` (sha256 `255470f6d102328c…`).
문장 대장: `docs/med66/ledger/91누12455.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C91Nu12455

namespace I1

/-!
## 쟁점 91누12455-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s8] 원문: "위 소외인이 의료인이 아니면서 의료행위를 한 경우에 해당함이 명백하므로"

**미증명** (vocab_gap): 순환: 문진·진맥·조제가 의료행위인지가 다투어졌고, 규칙은 의료행위를 평가적 술어 medicalAct로만 받는다. 진맥·조제를 옮길 원자 어휘가 없다. 또 원고가 시켰다는 인정과 처분이 든 호가 본문에 없어 원고 자신의 행위(OwnAct)도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 개설한 한의원의 종업원으로서 한의사의 자격이 없는 소외 최봉환이 원고의 부재중에" -/
  f1 : w.actor = some .employee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .employee }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누12455-2 — 보정용

법원의 결론: 재량권을 일탈·남용하지 않았다
[s10] 원문: "이 사건 처분이 재량권의 범위를 일탈하거나 남용한 것이라고 할 수 없다고 판단한 원심판결에 소론과 같은 위법이 있다고 볼 수 없으므로"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이라 규칙이 없다. 오래된 관행이라는 사정을 고려해도 일탈이 아니라고 한 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 개설한 한의원의 종업원으로서 한의사의 자격이 없는 소외 최봉환이 원고의 부재중에" -/
  f1 : w.actor = some .employee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .employee }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C91Nu12455
