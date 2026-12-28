import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2008-05-15 선고 2008다3671 (지체상금등)

원문: precedent-kr `민사/대법원/대법원_2008-05-15_2008다3671.md` (sha256 `c6833bc33db10e93…`).
문장 대장: `docs/sale573/ledger/2008다3671.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2008Da3671

namespace I1

/-!
## 쟁점 2008다3671-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s19] 원문: "목적물 수령시 검사의무와 즉시 하자통지의무를 이행하지 않더라도 원고가 피고에게 이 사건 가구의 하자로 인한 손해배상을 구할 수 있도록 한 것이라고 볼 것이다"

이 판결이 스스로 세운 법리로 증명함: art69_optional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 계약서 제12조는 어떠한 경우라도 품질상의 하자로 판명되면 피고는 지체없이 대체 납품하여야 하며 이로 인해 발생한 원고의 손해는 피고가 부담하도록 규정하고 있고, 제15조는 피고는 계약목적물의 준공 후 36개월간 품질 및 성능을 보증하며" -/
  f1 : w.absoluteWarranty = some true
  /-- [s11] 원문: "2005. 10. 31.에야 비로소 이 사건 가구들을 인도한 사실" -/
  f2 : w.delivered = onDay 20051031

theorem holding (w : World) (hf : Findings w) : Exempt69 w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absoluteWarranty := some true
    delivered := onDay 20051031 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2008Da3671
