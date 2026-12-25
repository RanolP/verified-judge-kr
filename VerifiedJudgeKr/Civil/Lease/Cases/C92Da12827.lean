import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1992-07-14 선고 92다12827 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1992-07-14_92다12827.md` (sha256 `e4e7f56599f448fe…`).
문장 대장: `docs/lease3/ledger/92다12827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C92Da12827

namespace I1

/-!
## 쟁점 92다12827-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "같은 취지로 판단한 원심판결은 정당하고"

**미증명** (no_facts): 경매 매수인에 대한 OppRequisites w에는 매각으로 소멸하는 최선순위 권리의 등기일(seniorDate)과 인도일·주민등록일이 필요한데 판결문에 그 날짜가 하나도 없다. 임대차계약 체결과 목적물이 주택이라는 사실 구절도 없다('이 사건 건물', '임차보증금'만 나온다). 대법원이 실제로 판단한 것(경매절차에서 권리신고를 하지 않아도 대항력을 잃지 않는다)은 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 건물을 경락받아 그 대금을 납부하여 소유권을 취득한 사실" -/
  f1 : w.rival = .auctionBuyer
  /-- [s13] 원문: "피고 1의 임차보증금이 3,000,000원" -/
  f2 : w.deposit = some 3000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    deposit := some 3000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다12827-2 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "같은 취지로 판단한 원심판결은 정당하고"

**미증명** (no_facts): 경매 매수인에 대한 OppRequisites w에는 매각으로 소멸하는 최선순위 권리의 등기일(seniorDate)과 인도일·주민등록일이 필요한데 판결문에 그 날짜가 하나도 없다. 임대차계약 체결과 목적물이 주택이라는 사실 구절도 없다('이 사건 건물', '임차보증금'만 나온다). 대법원이 실제로 판단한 것(경매절차에서 권리신고를 하지 않아도 대항력을 잃지 않는다)은 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 건물을 경락받아 그 대금을 납부하여 소유권을 취득한 사실" -/
  f1 : w.rival = .auctionBuyer
  /-- [s13] 원문: "피고 2의 임차보증금이 6,000,000원" -/
  f2 : w.deposit = some 6000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .auctionBuyer
    deposit := some 6000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C92Da12827
