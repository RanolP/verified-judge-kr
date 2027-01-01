import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1992-03-10 선고 91누5211 (국유재산사용변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-03-10_91누5211.md` (sha256 `af5feaef88f87746…`).
문장 대장: `docs/stateprop72/ledger/91누5211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C91Nu5211

namespace I1

/-!
## 쟁점 91누5211-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s12] 원문: "피고가 원고에게 이 사건 변상금의 부과처분을 한 것은 위법하다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: building_split, justified_status
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 ○○○(이하 소외인이라고 한다)은 1974. 11. 6. 부터 이 사건 대지를 소유하여 오다가 1980. 4. 10. 건축허가를 얻어 그 지상에 지하 1층 지상 7층의 철근콘크리트 슬래브지붕 건물 신축공사를 시작하여, 같은 해 10. 초순경 위 건물을 완공하였는데, 소외인은 이 사건 대지를 국가에 증여하여 같은 해 10. 14. 그 이전등기를 하였고, 한편 위 건물에 대하여는 같은 해 12. 17. 준공검사를 마치고 1981. 4. 30. 자신의 명의로소유권보존등기를 한 다음 이를 원고에게 양도하여 1986. 10. 4. 원고 앞으로의 소유권이전등기를 마친 사실" -/
  f1 : w.ground = some .buildingSplit
  /-- [s9] 원문: "1986. 10. 4. 원고 앞으로의 소유권이전등기를 마친 사실" -/
  f2 : w.use = some .ownsStructure
  /-- [m1] 원문: "국유재산법 제51조 제1항" -/
  f3 : w.regime = .state
  /-- [s12] 원문: "피고가 원고에게 이 사건 변상금의 부과처분을 한 것" -/
  f4 : w.act = some .levySurcharge

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → LevyUnlawful w := by
  intro hs
  exact ⟨hf.f4, Or.inl (justified_of_split w hf.f1 hs (Or.inl hf.f3))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .buildingSplit
    use := some .ownsStructure
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C91Nu5211
