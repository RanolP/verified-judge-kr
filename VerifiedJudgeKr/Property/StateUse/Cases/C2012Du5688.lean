import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-09-04 선고 2012두5688 (채무부존재확인)

원문: precedent-kr `일반행정/대법원/대법원_2014-09-04_2012두5688.md` (sha256 `ae809b24060ffff7…`).
문장 대장: `docs/stateprop72/ledger/2012두5688.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du5688

namespace I1

/-!
## 쟁점 2012두5688-1 — 검증용(사후 검증)

법원의 결론: 규칙이 다루지 않는 결론
[s18] 원문: "나머지 변상금 및 연체료에 관하여 내린 이 사건 처분은 위법하지 않다고 할 것이다"

**미증명** (rule_gap): 쟁점은 민사상 부당이득금을 변제받으면 변상금 부과·징수권이 어느 범위에서 소멸하는지와 나머지 변상금의 독촉처분이 적법한지다. 규칙에는 두 권리가 같은 금액 범위에서 경합하고 변제된 금액만큼만 소멸한다는 법리가 없고, 변제금·독촉처분을 담는 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "대한민국 소유인 이 사건 부동산" -/
  f1 : w.property = some .stateOwned
  /-- [s11] 원문: "이 사건 부동산을 허가 없이 점유·사용하였고" -/
  f2 : w.permit = some .never
  /-- [s11] 원문: "이 사건 부동산을 허가 없이 점유·사용하였고" -/
  f3 : w.use = some .direct
  /-- [s11] 원문: "2002. 12. 3.부터 2010. 2. 6.까지" -/
  f4 : w.useFrom = some 20021203 ∧ w.useTo = some 20100206

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    permit := some .never
    use := some .direct
    useFrom := some 20021203
    useTo := some 20100206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du5688
