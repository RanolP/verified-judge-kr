import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2009-05-20 선고 2008구합48374 (침사자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2009-05-20_2008구합48374.md` (sha256 `facd463a2e038295…`).
문장 대장: `docs/med66/ledger/2008구합48374.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2008GuHap48374

namespace I1

/-!
## 쟁점 2008구합48374-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s57] 원문: "침사가 그 자격 받은 침 시술행위 이외의 구 시술행위를 하는 것은 허용될 수 없다"

**미증명** (rule_gap): 순환: 침사에게 의료법 제27조 제1항이 적용되는지, 뜸 시술이 침사의 자격 밖인지가 다투어졌고, 이를 받는 술어 beyondLicense는 법원의 결론 그대로다. 침사·구사(의료유사업자)의 자격과 의료인 규정 준용(제81조)도 규칙에 없다. 또 처분이 든 제4호(delegate)의 규칙은 무자격자에게 시킨 경우만 담고 있어, 자신이 면허 밖의 행위를 한 이 사건은 beyondLicense를 받아도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2008. 9. 18. 원고에 대하여" -/
  f1 : w.dispDate = some 20080918
  /-- [s13] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate
  /-- [s11] 원문: "뜸을 놓아 구(灸) 시술행위를 하였다" -/
  f3 : w.actor = some .self
  /-- [s11] 원문: "2008. 6. 18. 위 시술소를 방문한" -/
  f4 : w.actDate = some 20080618

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080918
    ground := some .delegate
    actor := some .self
    actDate := some 20080618 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008구합48374-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s62] 원문: "재량권의 범위를 일탈하거나 그 행사를 남용한 것으로 볼 수는 없다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이어서 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2008. 9. 18. 원고에 대하여" -/
  f1 : w.dispDate = some 20080918
  /-- [s13] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080918
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008구합48374-3 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s55] 원문: "원고의 둘째 주장도 이유 없다"

**미증명** (rule_gap): 과잉금지원칙·명확성원칙에 관한 위헌 판단은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2008. 9. 18. 원고에 대하여" -/
  f1 : w.dispDate = some 20080918
  /-- [s13] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080918
    ground := some .delegate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2008GuHap48374
