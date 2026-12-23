import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1996-04-12 선고 95다55474 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1996-04-12_95다55474.md` (sha256 `bbb898843415c15e…`).
문장 대장: `docs/lease3/ledger/95다55474.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C95Da55474

namespace I1

/-!
## 쟁점 95다55474-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "이 사건 주택의 경매대금에서 피고가 임대차보증금을 우선변제받을 권리가 없다고 본 원심의 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 법원은 실제 표시(2층 202호)와 다른 302호로 된 주민등록이 공시방법으로 효력이 없다는 이유로 우선변제권을 부정했다. 규칙에서 이 사유(PriDefeated의 NoNoticeBefore)는 상대방의 권리 취득일(rivalDate)이 있어야 성립하는데, 판결문에는 강제경매를 신청한 원고(집행력 있는 채무명의에 기한 채권자)의 압류·경매개시일도, 근저당권자들의 등기일도 적혀 있지 않다(사건번호 94타경982만 있다). 상대방이 순위 기준일 없는 일반채권자라면 규칙에 그 경우의 공시 효력 없음 사유가 없기도 하다. 모든 날짜에 대해 주민등록에 공시 효력이 없다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 1992. 9. 18. 이 사건 주택의 소유자인 소외 1과 이 사건 주택에 관하여 보증금 23,000,000원, 임차기간 1992. 9. 30.부터 1년간 임차하기로 하는 내용으로 계약을 체결함" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 주택의 소유자인 소외 1과 이 사건 주택에 관하여" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "이 사건 주택의 소유자인 소외 1과" -/
  f3 : w.lessor = .owner
  /-- [s10] 원문: "보증금 23,000,000원" -/
  f4 : w.deposit = some 23000000
  /-- [s10] 원문: "1992. 10. 14. 임대차계약서상의 표시대로 전입신고를 하고" -/
  f5 : w.registered = some 19921014
  /-- [s10] 원문: "그 무렵 위 주택에 입주하여 1992. 10. 14. 임대차계약서상의 표시대로 전입신고를 하고" -/
  f6 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 19921014

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "302호로 된 피고의 주민등록은 이 사건 임대차의 공시방법으로 유효한 것으로 볼 수 없어" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ r : Nat, NoNoticeBefore w r := by
  intro r d _
  exact ha.a1 d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 23000000
    registered := some 19921014
    delivered := some 19921014
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C95Da55474
