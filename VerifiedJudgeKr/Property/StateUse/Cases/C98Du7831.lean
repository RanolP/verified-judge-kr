import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-03-10 선고 98두7831 (국유재산무단사용변상금추가징수처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-03-10_98두7831.md` (sha256 `66ecb22885058155…`).
문장 대장: `docs/stateprop72/ledger/98두7831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C98Du7831

namespace I1

/-!
## 쟁점 98두7831-1 — 보정용

법원의 결론: 무단점유자로서 변상금 부과 대상의 본문 요건에 해당한다
[s8] 원문: "1994. 3. 1. 이전의 점유사용에 관하여도 국유재산법 제51조 제1항의 변상금 부과대상이라고 본 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: third_party_no_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s7] 원문: "국유 행정재산인 이 사건 철도용지" -/
  f2 : w.property = some .stateOwned
  /-- [s11] 원문: "국유재산인 이 사건 토지 상에 건축된 원고 소유의 이 사건 건물" -/
  f3 : w.use = some .ownsStructure
  /-- [s7] 원문: "사용·수익허가권자인 소외 2로부터 이 사건 토지의 점유사용을 넘겨받으면서 피고의 승낙을 받지 아니하고" -/
  f4 : w.permit = some .fromThirdParty

theorem holding (w : World) (hf : Findings w) : Liable w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Covered, hf.f1, hf.f2]
  · simp [Occupies, hf.f3]
  · simp [Unpermitted, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .ownsStructure
    permit := some .fromThirdParty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두7831-2 — 보정용

법원의 결론: 규칙이 다루지 않는 결론
[s11] 원문: "해당한다고 한 원심의 판단에는 위 규정의 해석에 관한 법리오해의 위법이 있다"

**미증명** (rule_gap): 철도청소관국유재산관리규정 제30조의 사용요율 구분을 해석한 쟁점이다. 규칙은 요율 구간을 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "국유 행정재산인 이 사건 철도용지" -/
  f1 : w.property = some .stateOwned
  /-- [s11] 원문: "국유재산인 이 사건 토지 상에 건축된 원고 소유의 이 사건 건물" -/
  f2 : w.use = some .ownsStructure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .ownsStructure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C98Du7831
