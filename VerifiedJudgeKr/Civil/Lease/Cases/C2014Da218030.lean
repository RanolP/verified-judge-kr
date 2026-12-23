import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2016-10-13 선고 2014다218030 (건물인도등청구의소·임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2016-10-13_2014다218030_218047.md` (sha256 `6d54075fd93d1687…`).
문장 대장: `docs/lease3/ledger/2014다218030.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2014Da218030

namespace I1

/-!
## 쟁점 2014다218030-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s26] 원문: "이 사건 아파트에 대하여 주택임대차보호법 제3조 제1항에서 정한 대항력을 취득하였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고(반소원고, 이하 ‘피고’라고 한다)가 2007. 6. 12. 소외 1로부터 이 사건 아파트를 임대차보증금 3억 3,000만 원에 임차한 다음" -/
  f1 : w.leased = true
  /-- [s7] 원문: "이 사건 아파트를 임대차보증금 3억 3,000만 원에 임차" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "임대차보증금 3억 3,000만 원에 임차" -/
  f3 : w.deposit = some 330000000
  /-- [s7] 원문: "2007. 7. 4. 임대차계약서에 확정일자를 받은 사실" -/
  f4 : w.fixedDate = some 20070704
  /-- [s7] 원문: "피고는 2007. 7. 4. 이 사건 아파트를 인도받은 다음" -/
  f5 : w.delivered = some 20070704
  /-- [s7] 원문: "담보권 실행을 위한 경매절차에서 매수인으로서 매각대금을 납부한 다음" -/
  f6 : w.rival = .auctionBuyer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "재외국민인 피고의 동거 가족으로서 외국국적동포인 배우자 및 딸이 재외동포법에 따라 이 사건 아파트를 거소로 하여 한 국내거소신고는 주택임대차보호법상 대항력의 요건인 주민등록과 동일한 법적 효과가 인정된다고 보아야 한다" -/
  a1 : ∃ y : Nat, w.registered = some y

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w := by
  obtain ⟨y, hy⟩ := ha.a1
  exact ⟨max 20070704 y, 20070704, y, hf.f5, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 330000000
    fixedDate := some 20070704
    delivered := some 20070704
    registered := some 20070719
    rival := .auctionBuyer }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨20070719, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2014Da218030
