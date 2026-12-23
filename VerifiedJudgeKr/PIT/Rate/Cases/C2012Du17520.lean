import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-02-14 선고 2012두17520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-02-14_2012두17520.md` (sha256 `d78353f4b1f2f105…`).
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

**미증명** (no_facts): 판결문은 사실관계를 '그 판시와 같은 사실'로만 적는다. 처분이 적용한 세율 구분(주식 일반세율)을 말하는 구절이 없어 w.applied를 정할 수 없고, 양도일도 없다. 그래서 ¬ Applies w(= ¬ ShareGeneral w)를 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2007. 12. 31. 법률 제8825호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8825

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 양도주식은 구 소득세법 제104조 제1항 제4호 (나)목에 의한 중소기업의 주식에 해당하여" -/
  a1 : w.sme

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8825
    sme := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2012Du17520
