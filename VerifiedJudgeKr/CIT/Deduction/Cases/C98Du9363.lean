import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2001-05-08 선고 98두9363 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-05-08_98두9363.md` (sha256 `919ba188bb73b5d8…`).
문장 대장: `docs/cit19/ledger/98두9363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C98Du9363

namespace I1

/-!
## 쟁점 98두9363-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s11] 원문: "같은 취지에서 청산기간 중 부동산양도에 대한 특별부가세액을 잔여재산가액확정일 현재 국가에 대한 부채로서 자산총액에서 공제하여 청산소득금액을 계산하여야 한다는 원고 주장을 배척하고, 위 특별부가세액을 공제하지 않고 계산한 청산소득금액을 기초로 법인세액을 산정한 피고의 이 사건 과세처분이 적법하다고 판단한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: liquidation_tax
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "청산기간 중 부동산양도에 대한 특별부가세액" -/
  f1 : w.liquidationSurtax = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .liquidationTax hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liquidationSurtax := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C98Du9363
