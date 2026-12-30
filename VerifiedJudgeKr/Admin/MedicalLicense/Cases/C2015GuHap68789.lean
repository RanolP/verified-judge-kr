import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2016-06-23 선고 2015구합68789 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2016-06-23_2015구합68789.md` (sha256 `b5a7649757c32fa7…`).
문장 대장: `docs/med66/ledger/2015구합68789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2015GuHap68789

namespace I1

/-!
## 쟁점 2015구합68789-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s31] 원문: "의료법 제27조 제1항을 위반하였다고 보아야 하므로, 이 사건 처분의 사유가 인정된다"

**미증명** (vocab_gap): 순환: 한의사가 엑스선 골밀도측정기로 성장판 검사를 한 것이 면허된 것 이외의 의료행위인지가 바로 다툰 점이다. 사용한 기기, 검사 목적, 진단용 방사선 발생장치 규정의 취지 등을 종합한 판단이어서 World에는 평가 술어 beyondLicense밖에 없고, 이를 전제로 받으면 결론을 받는 것이 된다. 원고 자신의 행위라는 요건만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 2015. 5. 4. 원고에게" -/
  f1 : w.dispDate = some 20150504
  /-- [s13] 원문: "의료법 제27조 제1항, 제66조 제1항 제10호" -/
  f2 : w.ground = some .other
  /-- [s29] 원문: "원고의 이 사건 행위, 즉 한의사로서 이 사건 한의원에서 진단용 방사선 발생장치인 이 사건 기기를 사용하여 성장판 검사를 한 것" -/
  f3 : w.actor = some .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  have _ := hf.f1
  have _ := hf.f2
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20150504
    ground := some .other
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015구합68789-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s38] 원문: "이 사건 처분이 원고에게 지나치게 가혹하여 비례의 원칙을 위반하였다고 보기는 어렵다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정을 비교·교량하는 판단이어서 규칙이 없다. 법원은 기소유예에 따라 기준 3개월의 2분의 1을 감경한 1개월 15일이 처분기준에 맞고 위법성이 작지 않다는 점을 들었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 2015. 5. 4. 원고에게" -/
  f1 : w.dispDate = some 20150504
  /-- [s13] 원문: "의료법 제27조 제1항, 제66조 제1항 제10호" -/
  f2 : w.ground = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20150504
    ground := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2015GuHap68789
