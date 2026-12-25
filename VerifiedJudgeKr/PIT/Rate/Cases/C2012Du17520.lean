import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-02-14 선고 2012두17520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-14_2012두17520.md` (sha256 `d78353f4b1f2f105…`).
제1심: 서울행정법원 2011-12-06 선고 2011구단8065, precedent-kr `세무/하급심/서울행정법원_2011-12-06_2011구단8065.md` (sha256 `fdccb58fccbe30e9…`).
문장 대장: `docs/pit104/ledger/2012두17520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2012Du17520

namespace I1

/-!
## 쟁점 2012두17520-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s12] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 처분이 적용한 세율 구분(주식 일반세율)은 제1심에서 채웠다. 다툼은 중소기업 유예기간 중의 기업이 중소기업을 흡수합병하면 유예가 실효되는지이고, 이것이 곧 sme의 당부다(s9~s12). 구 중소기업기본법 제2조 제3항·시행령 제9조 제1호의 유예·실효 규칙이 없으므로, 판단 전제 sme 하나로 ¬ ShareGeneral w를 세우는 증명은 결론을 전제로 받는 것이라 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2007. 12. 31. 법률 제8825호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8825
  /-- [제1심 서울행정법원 2011-12-06 선고 2011구단8065 · b20] 원문: "세율(20%)을 적용하여"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.applied = .shareGeneral

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 양도주식은 구 소득세법 제104조 제1항 제4호 (나)목에 의한 중소기업의 주식에 해당하여" -/
  a1 : w.sme

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8825
    sme := True
    applied := .shareGeneral }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2012Du17520
