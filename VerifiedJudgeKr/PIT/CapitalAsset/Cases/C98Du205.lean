import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2000-09-29 선고 98두205 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-29_98두205.md` (sha256 `11900651795ccfa6…`).
문장 대장: `docs/pit94/ledger/98두205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C98Du205

namespace I1

/-!
## 쟁점 98두205-1 — 보정용

법원의 결론: 그 과세는 위법하다
[s9] 원문: "그러한 이축권의 양도도 양도소득세 과세대상인 자산의 양도에 해당할 여지가 없다"

이 판결이 스스로 세운 법리로 증명함: acquisition_purpose
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제1항 제2호" -/
  f1 : w.lawBefore = some 4803
  /-- [s9] 원문: "원고들이 구 도시계획법시행규칙 제7조 제1항 제3호 (사)목 (1)의 규정에 의하여 취득한 이축권의 양도" -/
  f2 : w.asset = some .relocationRight

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "부동산 자체의 취득을 목적으로 하는 권리를 의미한다고 볼 수 없으므로" -/
  a1 : ¬ w.aimsAtRealty

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  intro h
  rcases h with h | h | h | h | h | h
  · simp [LandCharge, hf.f2] at h
  · rcases h with ⟨_, h | h⟩
    · simp [hf.f2] at h
    · exact ha.a1 h.2
  · exact h.2.2.2 ⟨4803, hf.f1, by omega⟩
  · simp [ListedShareCharge, ShareItem, hf.f2] at h
  · simp [OldKosdaqCharge, hf.f2] at h
  · simp [UnlistedShareCharge, hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    asset := some .relocationRight }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C98Du205
