import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2007-06-15 선고 2005두5369 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-15_2005두5369.md` (sha256 `d95178b91b2b3cf5…`).
문장 대장: `docs/pit94/ledger/2005두5369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2005Du5369

namespace I1

/-!
## 쟁점 2005두5369-1 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s9] 원문: "실지거래가액에 의하여 양도차익을 산정하여야 한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: reconstruction_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제94조 제1항 제2호" -/
  f1 : w.lawBefore = some 6781
  /-- [s9] 원문: "이 사건 아파트는 재건축조합에 제공되어" -/
  f2 : w.asset = some .reconstructionHome
  /-- [s9] 원문: "이 사건 아파트는 재건축조합에 제공되어" -/
  f3 : w.providedToReconstruction = true
  /-- [s9] 원문: "구 주택건설촉진법에 의한 주택건설사업계획승인이 있은 이상" -/
  f4 : w.planApproved = true

theorem holding (w : World) (hf : Findings w) : RightAtActualPrice w := by
  exact ⟨⟨Or.inr ⟨6781, hf.f1, by omega⟩, Or.inl ⟨hf.f2, hf.f3, hf.f4⟩⟩, Or.inr ⟨6781, hf.f1, by omega⟩, 6781, hf.f1, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    asset := some .reconstructionHome
    providedToReconstruction := true
    planApproved := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2005Du5369
