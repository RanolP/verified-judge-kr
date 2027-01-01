import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-06-30 선고 2008두18939 (조세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-30_2008두18939.md` (sha256 `d5caf6222329e6a8…`).
문장 대장: `docs/cit41/ledger/2008두18939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du18939

namespace I1

/-!
## 쟁점 2008두18939-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s27] 원문: "한 피고의 이 사건 부가가치세 및 법인세 부과처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: deferred_rent_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "휴게소 등을 무상으로 이전하기로 하는 내용의 협약" -/
  f1 : w.method = .deferredRent
  /-- [s23] 원문: "그 신축원가 중 2002 내지 2004 사업연도에 대응하는 부분을 해당 사업연도의 익금에 산입" -/
  f2 : w.officeBasis = some .constructionCost

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "휴게소 등과 대가관계가 있는 부분" -/
  a1 : w.transferIsRent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeWrong w := by
  exact ⟨fun _ => ha.a1, .constructionCost, .expiryValue, hf.f2, by simp [basis, hf.f1], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .deferredRent
    officeBasis := some .constructionCost
    transferIsRent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2008Du18939
