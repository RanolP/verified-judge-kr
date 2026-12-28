import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1972-05-23 선고 72다485 (대여금(본소)·채무부존재확인등(반소))

원문: precedent-kr `민사/대법원/대법원_1972-05-23_72다485_486.md` (sha256 `555ab39806e29d92…`).
문장 대장: `docs/mort360/ledger/72다485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C72Da485

namespace I1

/-!
## 쟁점 72다485-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 없다
[s8] 원문: "이 사건 근저당권이나 연대보증채무는 소멸되는 것이 아니라 할 것이므로 같은 취지의 원심판결이유는 정당하고 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: pay_all
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "근저당권설정자가 됨과 동시에 연대보증인이 되고" -/
  f1 : w.party = some .guarantorSettlor
  /-- [s8] 원문: "1970.8.4 현재 주채무자의 원고에 대한 전 채무는 도합 13,217,407원이었다는 사실" -/
  f2 : w.debt = some 13217407
  /-- [s8] 원문: "변제공탁한 돈 9,699,814원" -/
  f3 : w.paid = some (.amount 9699814)
  /-- [s10] 원문: "채권최고액 금 800만원의 1번 근저당설정계약을 체결하여" -/
  f4 : w.kind = some .keun

theorem holding (w : World) (hf : Findings w) : ¬ Discharged w := by
  exact not_discharged_of_short (q := .guarantorSettlor) (p := 9699814) (d := 13217407) hf.f1 (by simp [LimitedToMax]) hf.f3 hf.f2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    party := some .guarantorSettlor
    debt := some 13217407
    paid := some (.amount 9699814) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C72Da485
