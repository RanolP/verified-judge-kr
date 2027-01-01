import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2024-06-27 선고 2024두31284 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2024-06-27_2024두31284.md` (sha256 `aff57418c942aa17…`).
문장 대장: `docs/stateprop72/ledger/2024두31284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2024Du31284

namespace I1

/-!
## 쟁점 2024두31284-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s14] 원문: "이 사건 가설건축물의 소유자가 아닌 원고들은 이 사건 토지의 무단점유자에 해당하지 않는다"

이 판결이 스스로 세운 법리로 증명함: building_owner_occupies_site
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 가설건축물은 소외인이 국유지인 이 사건 토지에 대한 사용허가를 받아 그 지상에 신축한 것이고, 원고들은 소외인으로부터 이 사건 가설건축물의 일부를 각 임차한 자에 불과함을 알 수 있다" -/
  f1 : w.use = some .buildingTenant
  /-- [s13] 원문: "국유지인 이 사건 토지" -/
  f2 : w.property = some .stateOwned

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  exact not_liable_of_tenant w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .buildingTenant
    property := some .stateOwned }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2024Du31284
