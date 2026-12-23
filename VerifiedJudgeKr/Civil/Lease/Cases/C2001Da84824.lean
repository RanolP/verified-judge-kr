import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-03-29 선고 2001다84824 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-03-29_2001다84824.md` (sha256 `61436b3d64be2033…`).
문장 대장: `docs/lease3/ledger/2001다84824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da84824

namespace I1

/-!
## 쟁점 2001다84824-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "개정 시행령의 규정이 막바로 개정법의 시행시점으로 소급하여 위 4, 5순위 근저당권에 대하여 적용될 수는 없는 것이다"

**미증명** (rule_gap): 법원은 개정법 시행(1989. 12. 30.) 뒤 개정 시행령 시행(1990. 2. 19.) 전에 설정된 4, 5순위 근저당권에 대해서는 개정 시행령을 소급 적용할 수 없고 종전 시행령이 효력을 유지한다고 했다. 규칙의 tierOf는 바로 이 구간(1989. 12. 30. ~ 1990. 2. 18.)을 none으로 두어 어느 기준표도 고르지 않으므로, 이 판결의 법리(종전 시행령 적용)를 담고 있지 않다. 그 구간에서 SmallTenant는 법원의 판단(smallInGap)으로만 정해지는데, 판결문은 종전 시행령의 금액과 견주어 피고가 소액임차인이 아니라고 말한 구절 없이 파기환송했다. 주택 소재지와 경매신청 등기일을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후" -/
  f1 : w.leased = true
  /-- [s7] 원문: "임차보증금 2,000만 원에" -/
  f2 : w.deposit = some 20000000
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후" -/
  f3 : w.delivered = some 19980301
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후 같은 달 9. 전입신고를 마친 사실" -/
  f4 : w.registered = some 19980309
  /-- [s7] 원문: "원고는 이 사건 부동산에 관하여 모두 7건의 근저당권을 설정하였는데" -/
  f5 : w.rival = .secured
  /-- [s8] 원문: "4, 5순위 각 근저당권이 설정될 당시인 1990. 2. 9.에 있어서는 어떤 범위에서 소액임차인에게 우선변제권을 인정해 줄 것인가에 관하여 개정법의 위임에 따른 구체적인 요건을 정한 새로운 대통령령이 아직 시행되기 전이었으므로" -/
  f6 : ∃ r : Nat, w.rivalDate = some r ∧ 19900208 ≤ r ∧ r ≤ 19900209

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Perfected w ∧ ∃ r : Nat, w.rivalDate = some r ∧ tierOf r = none := by
  obtain ⟨r, hr, h1, h2⟩ := hf.f6
  refine ⟨⟨19980309, 19980301, 19980309, hf.f3, hf.f4, by decide, by decide⟩, r, hr, ?_⟩
  unfold tierOf
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 20000000
    delivered := some 19980301
    registered := some 19980309
    rival := .secured
    rivalDate := some 19900208 }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ⟨19900208, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da84824
