import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2015-03-26 선고 2014다83142 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2015-03-26_2014다83142.md` (sha256 `b53ad40e1d818c3d…`).
문장 대장: `docs/guar428/ledger/2014다83142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2014Da83142

namespace I1

/-!
## 쟁점 2014다83142-1 — 보정용

법원의 결론: 보증인 보호를 위한 특별법이 적용되지 않는다
[s13] 원문: "원고의 주장을 배척한 것은 정당하고, 거기에 보증인보호법의 적용 대상에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: collateral_not_guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 근저당권설정계약은" -/
  f1 : w.personal = false

theorem holding (w : World) (hf : Findings w) : ¬ SpecialRegime w := by
  exact not_special_of_collateral w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    personal := false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2014Da83142
