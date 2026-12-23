import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-06-21 선고 2004다26133 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2007-06-21_2004다26133.md` (sha256 `d105826711434823…`).
문장 대장: `docs/lease3/ledger/2004다26133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2004Da26133

namespace I1

/-!
## 쟁점 2004다26133-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "원고들이 그 대지의 환가대금으로부터 피고의 채권에 우선하여 보증금을 배당받을 수 있다고 판단한 것은 정당하고"

**미증명** (vocab_gap): 판결문은 '피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로'라고 선후 관계만 적고 인도일·주민등록일·확정일자·근저당권설정등기일을 적지 않았다. World는 이 요건을 날짜 필드(delivered, registered, fixedDate, rivalDate)로만 받으므로 날짜 없는 선후 관계를 옮길 수 없다. 또 이 판결의 쟁점(미등기 주택의 임차인이 대지만의 경매에서 대지 환가대금에 우선변제권을 행사할 수 있는지)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 미등기 다세대주택의 임차인인 원고들" -/
  f1 : w.leased = true
  /-- [s16] 원문: "이 사건 미등기 다세대주택의 임차인인 원고들" -/
  f2 : w.premises = .dwelling
  /-- [s16] 원문: "피고가 이 사건 대지에 대한 근저당권을 설정받기 전에 대항요건 및 확정일자를 갖추었으므로, 피고의 근저당권에 기하여 신청된 이 사건 대지에 관한 경매절차" -/
  f3 : w.rival = .secured

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Housing w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2004Da26133
