import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2009-04-17 선고 2008구합45726 (치과의사면허자격정지및경고처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2009-04-17_2008구합45726.md` (sha256 `f35b527f69c448de…`).
문장 대장: `docs/med66/ledger/2008구합45726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2008GuHap45726

namespace I1

/-!
## 쟁점 2008구합45726-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s57] 원문: "‘소비자를 현혹할 우려가 있는 내용의 광고’에 해당한다고 할 것이다"

**미증명** (vocab_gap): 순환: 팝업창이 의료광고인지, 그 문구가 소비자를 현혹할 우려가 있는지가 다투어졌고, 이를 받는 술어는 otherBreach뿐이다. 의료광고(제56조)의 문구와 매체를 담을 원자 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2008. 10. 14. 원고에 대하여" -/
  f1 : w.dispDate = some 20081014
  /-- [s18] 원문: "의료법 제56조 제2항 제2호에 규정된 ‘소비자를 현혹할 우려’가 있는 내용의 의료광고에 해당한다는 이유로" -/
  f2 : w.ground = some .other
  /-- [s37] 원문: "표현이 기재된 팝업창을 만들었다" -/
  f3 : w.actor = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20081014
    ground := some .other
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008구합45726-2 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s68] 원문: "광고한 사실이 인정되는 이상, 원고의 이 부분 주장은 이유 없다"

**미증명** (vocab_gap): 순환: 표제를 바꾼 것이 심의받은 내용과 다른 광고인지가 다투어졌고, 이를 받는 술어는 otherBreach뿐이다. 문구와 사진을 더했다는 밑사실을 담을 원자 필드도, 심의(제57조)의 규칙도 없다. 경고처분이어서 자격정지 처분의 사유(ground)는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2008. 10. 14. 원고에 대하여" -/
  f1 : w.dispDate = some 20081014
  /-- [s68] 원문: "원고가 심의받은 광고내용에 새로운 표현과 사진을 추가하여 무료일간지에 광고한 사실" -/
  f2 : w.actor = some .self
  /-- [s38] 원문: "2008. 1. 3.자 무료일간지" -/
  f3 : w.actDate = some 20080103

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20081014
    actor := some .self
    actDate := some 20080103 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2008구합45726-3 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s70] 원문: "지나치게 가혹하다고 보기 어렵다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이어서 규칙에 없다. 경고처분을 담을 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2008. 10. 14. 원고에 대하여" -/
  f1 : w.dispDate = some 20081014

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20081014 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2008GuHap45726
