import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2022-02-17 선고 2019다300095 (건물명도·보증금반환)

원문: precedent-kr `민사/대법원/대법원_2022-02-17_2019다300095_300101.md` (sha256 `c8e0649ee34cfe12…`).
문장 대장: `docs/lease3/ledger/2019다300095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2019Da300095

namespace I1

/-!
## 쟁점 2019다300095-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s21] 원문: "원고가 주택임대차보호법 제3조 제4항에 따라 임대인의 지위를 승계하여 임대차보증금 반환의무를 부담한다고 볼 수도 없다"

**미증명** (rule_gap): 법원이 임차인의 주장을 물리친 이유는 대항요건의 흠이 아니다. 신탁계약에서 수탁자의 사전 승낙 아래 위탁자 명의로 임대하도록 약정했고 그 약정이 신탁원부에 기재되어 임차인에게 대항할 수 있으므로, 수탁자는 보증금 반환의무를 지는 임대인의 지위에 있지 않고 수탁자로부터 소유권을 취득한 공매 매수인도 그 지위를 승계하지 않는다는 것이다(s19~s21). 규칙에는 신탁원부 기재의 대항력과 '승계될 임대인 지위가 양도인에게 있는가'를 담은 것이 없다. OppDefeated의 네 사유(통정허위표시, 임대권한 없음, 공시 효력 없는 주민등록, 대항요건 상실) 어느 것도 판결문에 없고, ¬ Opposable은 공매로 소멸한 최선순위 권리의 등기일(seniorDate) 구절이 없어 정해지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2007. 7. 3. 케이피와 이 사건 오피스텔에 관하여 임대차계약을 체결한 후" -/
  f1 : w.leased = true
  /-- [s20] 원문: "이 사건 오피스텔에 관한 부동산담보신탁 이후에 위탁자인 케이피로부터 이를 임차한 피고" -/
  f2 : w.lessor = .nonOwner
  /-- [s16] 원문: "2007. 7. 3. 케이피와 이 사건 오피스텔에 관하여 임대차계약을 체결한 후 이 사건 오피스텔을 인도받아 거주하면서" -/
  f3 : ∃ x : Nat, w.delivered = some x ∧ 20070703 ≤ x
  /-- [s16] 원문: "2007. 7. 3. 케이피와 이 사건 오피스텔에 관하여 임대차계약을 체결한 후 이 사건 오피스텔을 인도받아 거주하면서 해당 주소로 주민등록을 이전하고" -/
  f4 : ∃ y : Nat, w.registered = some y ∧ 20070703 ≤ y
  /-- [s16] 원문: "확정일자를 받았고" -/
  f5 : ∃ f : Nat, w.fixedDate = some f
  /-- [s16] 원문: "계속 거주하다가 2017. 9. 14. 퇴거하였다" -/
  f6 : w.lostDate = some 20170914
  /-- [s17] 원문: "2016. 8. 31. 공매절차에서 이 사건 오피스텔을 취득하였다" -/
  f7 : w.rival = .auctionBuyer
  /-- [s17] 원문: "2016. 8. 31. 공매절차에서 이 사건 오피스텔을 취득하였다" -/
  f8 : w.rivalDate = some 20160831

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lessor := .nonOwner
    delivered := some 20070703
    registered := some 20070703
    fixedDate := some 20070703
    lostDate := some 20170914
    rival := .auctionBuyer
    rivalDate := some 20160831 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨20070703, ?_, ?_⟩, ⟨20070703, ?_, ?_⟩, ⟨20070703, ?_⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2019Da300095
