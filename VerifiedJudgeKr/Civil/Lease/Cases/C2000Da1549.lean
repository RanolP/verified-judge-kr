import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-04-21 선고 2000다1549 (건물명도·임대차보증금등)

원문: precedent-kr `민사/대법원/대법원_2000-04-21_2000다1549_1556.md` (sha256 `06521e56588888fa…`).
문장 대장: `docs/lease3/ledger/2000다1549.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da1549

namespace I1

/-!
## 쟁점 2000다1549-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s9] 원문: "위 임차권으로써 원고에게 대항할 수 없다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면 이러한 원심의 사실인정과 판단은 옳다고 여겨지고"

**미증명** (rule_gap): 대항력을 막는 사유(OppDefeated)의 공시 효력 없음은 기준일 전의 모든 날에 주민등록이 임대차를 공시하지 못했을 것(NoNoticeBefore)을 요구한다. 이 판결은 처음 전입신고 때는 맞던 지번이 대지 분할·지번 변경(1991. 3. 21.) 뒤 달라져, 경매개시결정 기입등기(1997. 7. 5.) 때부터 주소가 고쳐진 1998. 2. 3. 전까지 유효한 공시방법이 아니었다고 본 것이어서(a1), 지번 변경 전의 날짜에 관해서는 판단이 없다. 공시 효력을 중간에 잃은 경우를 규칙이 담고 있지 않다. 또 경매 매수인에 대한 기준일인 소멸하는 최선순위 권리의 등기일(seniorDate)을 말하는 구절도 없다(강제경매 개시결정 기입등기일만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2층 주택인 이 사건 건물 중 1층을 당시 소유자인 소외인으로부터 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "2층 주택인 이 사건 건물 중 1층" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "당시 소유자인 소외인으로부터 임차하여" -/
  f3 : w.lessor = .owner
  /-- [s9] 원문: "대구 달서구 (주소 1 생략)에 위치한 2층 주택" -/
  f4 : w.site = some .metro
  /-- [s9] 원문: "1996. 10. 30.에 금 30,000,000원으로 각기 증액된 사실" -/
  f5 : w.deposit = some 30000000
  /-- [s9] 원문: "강제경매절차에서 이 사건 건물을 낙찰받아" -/
  f6 : w.rival = .auctionBuyer
  /-- [s9] 원문: "1997. 7. 5. 경매개시결정의 기입등기가 마쳐진 강제경매절차" -/
  f7 : w.auctionReg = some 19970705

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "1997. 7. 5. 경매개시결정의 기입등기가 마쳐진 강제경매절차에서 이 사건 건물을 낙찰받아 1998. 8. 25. 원고 명의로 소유권이전등기를 하였고, 피고의 주민등록상 주소는 위 기입등기 후인 1998. 2. 3.에야 비로소 (주소 2 생략)에서 (주소 1 생략)로 변경된 사실을 인정한 다음, 피고는 임대차 목적물인 이 사건 건물 중 1층에 관하여 유효한 공시방법인 주민등록을 갖추었다고 볼 수 없어" -/
  a1 : ∀ d : Nat, 19970705 ≤ d → d < 19980203 → ¬ w.regPublic d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .owner
    site := some .metro
    deposit := some 30000000
    rival := .auctionBuyer
    auctionReg := some 19970705
    regPublic := fun d => d < 19970705 ∨ 19980203 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]
  intro d h1 h2
  omega

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da1549
