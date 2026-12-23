import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2007-12-13 선고 2007다55088 (임차보증금반환)

원문: precedent-kr `민사/대법원/대법원_2007-12-13_2007다55088.md` (sha256 `c7948cf1e3d166e5…`).
문장 대장: `docs/lease3/ledger/2007다55088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da55088

namespace I1

/-!
## 쟁점 2007다55088-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s46] 원문: "원고의 주된 목적이 대항력 있는 임차인으로 보호받아 후순위권리자 기타 채권자보다 우선하여 채권을 회수하려는 것에 있었는지에 관해서 더 심리해 보았어야 할 것임에도"

**미증명** (court_undetermined): 대법원은 임대차계약의 주된 목적이 대항력 있는 임차인으로 보호받아 채권을 우선 회수하려는 데 있었던 것이 아닌가 하는 의심이 든다고만 하고, 이를 더 심리하라며 파기환송했다. 대항력이 있는지 없는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 임대차계약을 체결한 사실" -/
  f1 : w.leased = true
  /-- [s28] 원문: "5,000만 원을 이 사건 임대차보증금으로 대체하기로 하고" -/
  f2 : w.deposit = some 50000000
  /-- [s38] 원문: "이 사건 빌라를 인도받아 주민등록을 마치고 거주함으로써" -/
  f3 : w.premises = .dwelling
  /-- [s11] 원문: "2001. 9. 3. 이 사건 빌라 소재지로 주민등록 전입신고를 마침으로써" -/
  f4 : w.registered = some 20010903
  /-- [s12] 원문: "이 사건 빌라를 낙찰받아 소유권을 취득한 피고" -/
  f5 : w.rival = .auctionBuyer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 50000000
    registered := some 20010903
    rival := .auctionBuyer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2007Da55088
