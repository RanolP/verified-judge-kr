import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-01-30 선고 2000다58026 (건물명도·임차보증금반환)

원문: precedent-kr `민사/대법원/대법원_2001-01-30_2000다58026_58033.md` (sha256 `c5afd6c78a96a1b4…`).
문장 대장: `docs/lease3/ledger/2000다58026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da58026

namespace I1

/-!
## 쟁점 2000다58026-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "피고는 위 임차권으로써 이 사건 부동산의 낙찰인인 원고에게 대항할 수 있다"

**미증명** (no_facts): 목적물이 판결문에 '이 사건 부동산'으로만 적혀 있고 주택(주거용 건물)이라고 말하는 인정사실·판단 구절이 없어 Housing w(법 제2조), 따라서 LeaseCovered w를 끌어낼 수 없다. 나머지 요건(계약 체결, 소멸하는 제1순위 근저당권 등기일 전의 인도·주민등록)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산을 임대차보증금은 4,500만 원, 임대차기간은 1996. 1. 2.부터 1996년 10월까지로 정하여 임차하는 임대차계약을 체결한 후" -/
  f1 : w.leased = true
  /-- [s9] 원문: "임대인인 소외인이 피고와 위 임대차계약을 체결한 이후에, 그리고 피고가 위 전입신고를 한 이후에 이 사건 부동산에 대한 소유권을 취득하였다" -/
  f2 : w.lessor = .nonOwner
  /-- [s8] 원문: "임대차보증금은 4,500만 원" -/
  f3 : w.deposit = some 45000000
  /-- [s8] 원문: "이 사건 부동산에 입주한 뒤 1996. 1. 12. 주민등록 전입신고를 마쳤고" -/
  f4 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19960112
  /-- [s8] 원문: "1996. 1. 12. 주민등록 전입신고를 마쳤고" -/
  f5 : w.registered = some 19960112
  /-- [s8] 원문: "원고(반소피고, 이하 '원고'라고만 한다)가 이 사건 부동산을 낙찰받아 1999. 6. 28. 그 낙찰대금을 완납하였다" -/
  f6 : w.rival = .auctionBuyer
  /-- [s8] 원문: "1999. 6. 28. 그 낙찰대금을 완납하였다" -/
  f7 : w.rivalDate = some 19990628
  /-- [s8] 원문: "수원지방법원 1997. 3. 19. 접수 제23453호로 소유권이전등기를 경료하였고, 한편 같은 날 소외인은 이 사건 부동산에 관하여 같은 법원 접수 제23454호로 근저당권자 한국주택은행, 채무자 소외인, 채권최고액 690만 원으로 하는 제1순위 근저당권설정등기를" -/
  f8 : w.seniorDate = some 19970319

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 주민등록은 피고가 전입신고를 마친 1996. 1. 12.부터 임대차를 공시하는 기능을 수행하고 있었다고 할 것이고" -/
  a1 : ∀ d : Nat, 19960112 ≤ d → w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.leased = true ∧ ∃ r : Nat, refDate w = some r ∧ EffectiveBefore w r := by
  obtain ⟨x, hx, hxle⟩ := hf.f4
  exact ⟨hf.f1, 19970319, by simp [refDate, hf.f6, hf.f8], effective_intro w 19970319 x 19960112 hx hf.f5 (by omega) (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    deposit := some 45000000
    delivered := some 19960102
    registered := some 19960112
    rival := .auctionBuyer
    rivalDate := some 19990628
    seniorDate := some 19970319 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da58026
