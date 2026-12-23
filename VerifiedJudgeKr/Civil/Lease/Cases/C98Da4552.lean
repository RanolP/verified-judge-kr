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

**미증명** (rule_gap): 법원의 결론은 대항력과 우선변제권을 함께 가진 임차인이 제1경매절차에서 배당요구를 하여 전액을 받지 못했으면 우선변제권은 그 경락으로 소멸하고 제2경매절차에서는 배당받을 수 없다는 것이다. 앞선 경매의 경락으로 우선변제권이 소멸한다는 법리는 규칙(PriDefeated의 사유)에 없다. 대항요건·확정일자·근저당권설정등기의 날짜도 판결문에 없다('원고의 근저당권설정등기에 앞서 대항요건과 확정일자를 갖춘 임차인'이라는 원심 판단만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 주택에 관하여는 제1경매에서 배당받을 수 있었던 금액을 공제한 잔액의 범위에서 피고들의 임대차관계가 소외 2에게 승계되었다" -/
  f1 : w.leased = true
  /-- [s7] 원문: "이 사건 주택에 관하여는 제1경매에서 배당받을 수 있었던 금액을 공제한 잔액의 범위에서 피고들의 임대차관계가" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "위 대지의 근저당권자인 원고" -/
  f3 : w.rival = .secured

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Da4552
