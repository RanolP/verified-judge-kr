import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-07-16 선고 2011다76402 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2014-07-16_2011다76402.md` (sha256 `6d8e1d4dbdc8df3e…`).
문장 대장: `docs/stateprop72/ledger/2011다76402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2011Da76402

namespace I1

/-!
## 쟁점 2011다76402-1 — 검증용(사후 검증)

법원의 결론: 민사상 부당이득반환을 구할 수 있다
[s10] 원문: "원고는 무단점유자를 상대로 변상금 부과·징수권의 행사와 별도로 민사상 부당이득반환청구의 소를 제기할 수 있다"

이 판결이 스스로 세운 법리로 증명함: separate_civil_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고를 상대로 부당이득의 반환을 구하는 이 사건 소를 제기한 사실" -/
  f1 : w.civilSuit = some true
  /-- [s11] 원문: "피고를 상대로 부당이득의 반환을 구하는 이 사건 소를 제기한 사실" -/
  f2 : w.claim = some .ownerUnjust
  /-- [s11] 원문: "국가 소유의 잡종재산인 이 사건 토지" -/
  f3 : w.property = some .stateOwned

theorem holding (w : World) (hf : Findings w) : CivilAllowed w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    civilSuit := some true
    claim := some .ownerUnjust
    property := some .stateOwned }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2011Da76402
