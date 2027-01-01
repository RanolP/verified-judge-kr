import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1987-03-24 선고 86누769 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누769.md` (sha256 `c1997cceb9ba02ba…`).
문장 대장: `docs/pit88/ledger/86누769.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C86Nu769

namespace I1

/-!
## 쟁점 86누769-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s12] 원문: "원심의 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: security_liquidation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1979.3.21 소외 조남석에게 본건 부동산을 대금 37,000,000원에 매각하여, 그 대금중 위 대위변제 금액을 제외한 잔액 16,480,000원을 원고의 채권 6,200,000원과 위 정일용의 채권 25,350,000원에 안분비례하여 원고가 그중 3,238,542원을 차지하였다" -/
  f1 : w.form = some .securityLiquidation
  /-- [s9] 원문: "담보의 목적으로 위 가등기에 기한 본등기를 경료받기로 한 사실" -/
  f2 : w.form = some .securityLiquidation

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityLiquidation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C86Nu769
