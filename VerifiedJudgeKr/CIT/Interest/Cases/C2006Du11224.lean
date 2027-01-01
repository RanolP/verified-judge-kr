import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2009-05-14 선고 2006두11224 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-14_2006두11224.md` (sha256 `60a3827b4b801cc4…`).
문장 대장: `docs/cit28/ledger/2006두11224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2006Du11224

namespace I1

/-!
## 쟁점 2006두11224-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s24] 원문: "업무무관 가지급금에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: collateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고가 국민은행 등에 대한 정기예금을 담보로 제공" -/
  f1 : w.pay = .collateral
  /-- [s16] 원문: "소외 회사들은 위 각 정기예금 예치 후 곧바로 이를 담보로 국민은행 등으로부터 담보제공액과 동일한 금액을 각 대출받은 사실" -/
  f2 : w.lentByBank = true

theorem holding (w : World) (hf : Findings w) : ¬ LoanTarget w := by
  intro h
  have h1 := h.1.2.1
  simp only [LendingLike, hf.f1] at h1
  exact h1.1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .collateral
    lentByBank := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2006Du11224
