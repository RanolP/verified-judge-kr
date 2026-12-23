import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-04-13 선고 99다4207 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1999-04-13_99다4207.md` (sha256 `0ea37eb8869e7c2a…`).
문장 대장: `docs/lease3/ledger/99다4207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da4207

namespace I1

/-!
## 쟁점 99다4207-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "위 각 주민등록은 피고들의 각 임대차의 공시방법으로서 유효하다고 할 수 없다 할 것이다"

**미증명** (rule_gap): 법원은 주민등록에 공시 효력이 없다는 이유로 임차인들이 대항력(우선배당의 전제)을 갖추지 못했다고 보았다. 규칙에서 공시 효력 없음이 우선변제권을 막는 것은 상대방의 권리 취득일(PriDefeated의 rivalDate)이나 경매신청 등기일(SmallDefeated의 auctionReg)을 기준으로 한 NoNoticeBefore뿐인데, 상대방인 원고는 순위 기준일이 없는 일반채권자이고 판결문에는 경매신청일(1997. 2. 19.)만 있고 경매신청의 등기일은 없다. Perfected(인도·주민등록의 날짜)는 공시 효력을 묻지 않으므로 ¬ Priority도 이 판단에서 나오지 않는다. 전입신고일·인도일·확정일자도 판결문에 없다. 대법원은 나머지 상고이유 판단을 생략하고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 1은 소외 1로부터 위 주택 중 지하실을 임차보증금 10,000,000원에 임차한 임차인으로서" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택은 4개의 독립된 동(棟)이 하나의 단지를 이루고 있는 ○○연립주택의 1동 중 1세대인데" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "지하실을 임차보증금 10,000,000원에 임차한" -/
  f3 : w.deposit = some 10000000
  /-- [s8] 원문: "확정된 판결에 따른 금 14,000,000원 및 그에 대한 지연손해금의 채무명의에 기하여, 1997. 2. 19. 지하실과 1층으로 구성된 이 사건 주택 중 소외 1의 1/2 지분에 관하여 서울지방법원 북부지원 97타경(사건번호 3 생략)호로 강제경매신청을 한 사실" -/
  f4 : w.rival = .unsecured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "'라동 103호'로 된 피고들의 각 주민등록은 그로써 당해 임대차건물에 피고들이 주소 또는 거소를 가진 자로 등록되어 있는지를 인식할 수 있다고 보이지 아니하므로, 위 각 주민등록은 피고들의 각 임대차의 공시방법으로서 유효하다고 할 수 없다" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ r : Nat, NoNoticeBefore w r := by
  intro r d _
  exact ha.a1 d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 10000000
    rival := .unsecured
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99다4207-2 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "위 각 주민등록은 피고들의 각 임대차의 공시방법으로서 유효하다고 할 수 없다 할 것이다"

**미증명** (rule_gap): 법원은 주민등록에 공시 효력이 없다는 이유로 임차인들이 대항력(우선배당의 전제)을 갖추지 못했다고 보았다. 규칙에서 공시 효력 없음이 우선변제권을 막는 것은 상대방의 권리 취득일(PriDefeated의 rivalDate)이나 경매신청 등기일(SmallDefeated의 auctionReg)을 기준으로 한 NoNoticeBefore뿐인데, 상대방인 원고는 순위 기준일이 없는 일반채권자이고 판결문에는 경매신청일(1997. 2. 19.)만 있고 경매신청의 등기일은 없다. Perfected(인도·주민등록의 날짜)는 공시 효력을 묻지 않으므로 ¬ Priority도 이 판단에서 나오지 않는다. 전입신고일·인도일·확정일자도 판결문에 없다. 대법원은 나머지 상고이유 판단을 생략하고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 2는 소외 1로부터 1층을 임차보증금 35,000,000원에 임차한 임차인으로서" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 주택은 4개의 독립된 동(棟)이 하나의 단지를 이루고 있는 ○○연립주택의 1동 중 1세대인데" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "1층을 임차보증금 35,000,000원에 임차한" -/
  f3 : w.deposit = some 35000000
  /-- [s8] 원문: "확정된 판결에 따른 금 14,000,000원 및 그에 대한 지연손해금의 채무명의에 기하여, 1997. 2. 19. 지하실과 1층으로 구성된 이 사건 주택 중 소외 1의 1/2 지분에 관하여 서울지방법원 북부지원 97타경(사건번호 3 생략)호로 강제경매신청을 한 사실" -/
  f4 : w.rival = .unsecured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "'라동 103호'로 된 피고들의 각 주민등록은 그로써 당해 임대차건물에 피고들이 주소 또는 거소를 가진 자로 등록되어 있는지를 인식할 수 있다고 보이지 아니하므로, 위 각 주민등록은 피고들의 각 임대차의 공시방법으로서 유효하다고 할 수 없다" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ r : Nat, NoNoticeBefore w r := by
  intro r d _
  exact ha.a1 d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 35000000
    rival := .unsecured
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C99Da4207
