import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2014-12-24 선고 2012두22133 (재직기간합산반납금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-12-24_2012두22133.md` (sha256 `106c47f988788bfb…`).
문장 대장: `docs/opens65/ledger/2012두22133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2012Du22133

namespace I1

/-!
## 쟁점 2012두22133-1 — 보정용

법원의 결론: 합산반납금(이자)을 낼 의무가 없다
[s10] 원문: "재직기간 합산승인으로 원고에게 합산반납금 납부의무가 당연히 존재한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: lapsed_no_repayment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 5년 8개월에 대한 재직기간 합산신청을 하여 이를 인정받은 사실" -/
  f1 : w.merged = some true
  /-- [s10] 원문: "퇴직급여(퇴직일시금) 청구를 하지 아니하여 그 권리가 시효로 소멸한 후" -/
  f2 : w.priorBenefit = some .lapsed

theorem holding (w : World) (hf : Findings w) : ¬ RepaymentDuty w := by
  simp [RepaymentDuty, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    merged := some true
    priorBenefit := some .lapsed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2012Du22133
