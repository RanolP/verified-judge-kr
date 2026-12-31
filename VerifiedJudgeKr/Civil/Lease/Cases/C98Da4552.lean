import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-03-27 선고 98다4552 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-03-27_98다4552.md` (sha256 `5f385043bdaa7d5b…`).
문장 대장: `docs/lease3/ledger/98다4552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Da4552

namespace I1

/-!
## 쟁점 98다4552-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "임차인의 우선변제권은 경락으로 인하여 소멸하는 것이므로 피고들은 제2경매절차에서 배당을 받을 수 없다고 할 것인바"

이 판결이 스스로 세운 법리로 증명함: priority_ends_with_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 주택에 관하여는 제1경매에서 배당받을 수 있었던 금액을 공제한 잔액의 범위에서 피고들의 임대차관계가 소외 2에게 승계되었다" -/
  f1 : w.leased = true
  /-- [s7] 원문: "이 사건 주택에 관하여는 제1경매에서 배당받을 수 있었던 금액을 공제한 잔액의 범위에서 피고들의 임대차관계가" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "위 대지의 근저당권자인 원고" -/
  f3 : w.rival = .secured
  /-- [s8] 원문: "우선변제권을 선택하여 제1경매절차에서 보증금 전액에 대하여 배당요구를 하였으나" -/
  f4 : w.priorExercise = some .demand
  /-- [s7] 원문: "제1경매로 인하여 선순위인 소외 1 명의의 근저당권과 함께 소멸하여 피고들은 낙찰인인 소외 2에 대하여" -/
  f5 : w.priorSold = true

theorem holding (w : World) (hf : Findings w) : PriBarred w := by
  exact Or.inl ⟨⟨.demand, hf.f4⟩, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    priorExercise := some .demand
    priorSold := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da4552
