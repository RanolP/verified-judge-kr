import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2022-01-27 선고 2018두39027 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2018두39027.md` (sha256 `ffee53693ea2f645…`).
문장 대장: `docs/vat29/ledger/2018두39027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2018Du39027

namespace I2

/-!
## 쟁점 2018두39027-2 — 검증용(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s34] 원문: "후불임대료에 관한 부가가치세 과세표준 산정방법에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각각 건축물을 신축하여 일정한 기간 동안 사용하면서 매년 토지사용료를 지급하고 토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로 한 것" -/
  f1 : w.setting = .landLeaseWithReversion
  /-- [s14] 원문: "이 사건 각 건축물의 토지사용기간 만료 시 가액을 토지사용기간으로 안분한 금액을 기초로 하되" -/
  f2 : w.basis = .receivedValue
  /-- [s11] 원문: "2008년 제2기분과 2009년 제1기분" -/
  f3 : 20080701 ≤ w.date ∧ w.date ≤ 20090630

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp only [MethodAllowed, hf.f1]
  intro h
  rcases h with h | h | ⟨_, h, _⟩
  · simp [hf.f2] at h
  · simp [hf.f2] at h
  · exact absurd (Nat.le_trans h hf.f3.2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .landLeaseWithReversion
    basis := .receivedValue
    date := 20080701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018두39027-3 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s38] 원문: "대가관계와 부가가치세법상 시가의 개념에 관한 법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (other): 기간 만료 뒤 건축물 소유권 이전이 토지 임대의 대가(후불 임대료)인지가 다툼이다. 그 대가관계 판단을 전제로 받으면 곧 결론이다.
-/

end I3

end VJK.VAT.TaxBase.Cases.C2018Du39027
