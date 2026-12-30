import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2008-10-10 선고 2008구합11945 (한의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2008-10-10_2008구합11945.md` (sha256 `21ecb8f82cf6ab9c…`).
문장 대장: `docs/med66/ledger/2008구합11945.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2008GuHap11945

namespace I1

/-!
## 쟁점 2008구합11945-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s83] 원문: "한의사의 면허 범위 이외의 의료행위를 한 때에 해당한다고 할 것이다"

**미증명** (rule_gap): 순환: 성장판 검사가 한방의료행위에 드는지(면허 밖인지)가 다투어졌고, 이를 받는 술어 beyondLicense는 법원의 결론 그대로다. 기기의 성질과 검사 목적을 담을 원자 필드가 없다. 또 처분이 든 제4호(delegate)의 규칙은 무자격자에게 시킨 경우만 담고 있어, 자신이 면허 밖의 행위를 한 이 사건은 beyondLicense를 받아도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2008. 3. 5. 원고에 대하여" -/
  f1 : w.dispDate = some 20080305
  /-- [s15] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate
  /-- [s12] 원문: "사용하여 성장판 검사를 실시하였다" -/
  f3 : w.actor = some .self
  /-- [s11] 원문: "2007. 1. 9.부터 2007. 3. 2.까지" -/
  f4 : w.actDate = some 20070109

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080305
    ground := some .delegate
    actor := some .self
    actDate := some 20070109 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008구합11945-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용했다
[s85] 원문: "재량권의 범위를 넘거나 재량권을 남용한 것으로서 위법하다고 할 것이다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이어서 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2008. 3. 5. 원고에 대하여" -/
  f1 : w.dispDate = some 20080305
  /-- [s15] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080305
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2008GuHap11945
