import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-03-24 선고 98두7732 (국유재산무단점유변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-03-24_98두7732.md` (sha256 `4804fda835fb8f9d…`).
문장 대장: `docs/stateprop72/ledger/98두7732.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C98Du7732

namespace I1

/-!
## 쟁점 98두7732-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s11] 원문: "국유재산법 제51조 제1항의 규정에 의한 변상금 부과대상이 되는 무단 점유 내지 사용·수익이라고 볼 수는 없고"

이 판결이 스스로 세운 법리로 증명함: co_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고와 국가 및 소외인 3인의 공유인 이 사건 대지" -/
  f1 : w.ground = some .coOwner
  /-- [s8] 원문: "이 사건 대지 중 원고 소유 건물들의 부지" -/
  f2 : w.use = some .ownsStructure
  /-- [s12] 원문: "국유재산법 제51조 제1항" -/
  f3 : w.regime = .state

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact Or.inl (justified_of_coOwner w hf.f1 (Or.inl hf.f3))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .coOwner
    use := some .ownsStructure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C98Du7732
