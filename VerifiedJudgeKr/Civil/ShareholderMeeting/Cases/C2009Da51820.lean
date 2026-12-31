import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2009-11-26 선고 2009다51820 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2009-11-26_2009다51820.md` (sha256 `07c8ea0577652876…`).
원심: 서울고등법원 2009-06-11 선고 2008나97951, precedent-kr `민사/하급심/서울고등법원_2009-06-11_2008나97951.md` (sha256 `129ddf81886f72db…`).
제1심: 서울중앙지방법원 2008-09-24 선고 2008가합49481, precedent-kr `민사/하급심/서울중앙지방법원_2008-09-24_2008가합49481.md` (sha256 `1dabc28fee0a14ec…`).
문장 대장: `docs/shmeet376/ledger/2009다51820.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2009Da51820

namespace I1

/-!
## 쟁점 2009다51820-1 — 보정용

법원의 결론: 문제된 의결권을 행사할 수 있다
[s12] 원문: "이 사건 정관조항은 강행법규에 위배되고 주주의 의결권을 부당하게 제한하는 무효의 조항이라고 판단한 다음"

이 판결이 스스로 세운 법리로 증명함: pool_clause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사는 2008. 3. 27. 주주총회에서" -/
  f1 : w.meetingDate = some 20080327
  /-- [s11] 원문: "소외인을 감사로 선임하는 결의" -/
  f2 : w.matter = some .auditorElection
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식" -/
  f3 : w.plaintiff = some .shareholder
  /-- [s11] 원문: ""감사의 선임에 관하여 의결권을 행사할 ‘주주의 본인과 그 특수관계인 등’이 소유하는 의결권 있는 주식의 합계가 의결권 있는 발행주식총수의 100분의 3을 초과하는 경우, 그 주주는 그 초과하는 주식에 관하여는 의결권을 행사하지 못한다"고 규정하여" -/
  f4 : w.charterPools = some true
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식에 관하여 의결권을 제한한 사실" -/
  f5 : w.largest = some false

theorem holding (w : World) (hf : Findings w) : PoolClauseVoid w := by
  exact ⟨hf.f2, hf.f4, hf.f5, _, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20080327
    matter := some .auditorElection
    plaintiff := some .shareholder
    charterPools := some true
    largest := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다51820-2 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s12] 원문: "이 사건 결의는 결의방법에 법령에 위반한 하자가 있는 경우에 해당한다고 보아"

이 판결이 스스로 세운 법리로 증명함: pool_clause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사는 2008. 3. 27. 주주총회에서" -/
  f1 : w.meetingDate = some 20080327
  /-- [s11] 원문: "소외인을 감사로 선임하는 결의" -/
  f2 : w.matter = some .auditorElection
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식" -/
  f3 : w.plaintiff = some .shareholder
  /-- [s11] 원문: ""감사의 선임에 관하여 의결권을 행사할 ‘주주의 본인과 그 특수관계인 등’이 소유하는 의결권 있는 주식의 합계가 의결권 있는 발행주식총수의 100분의 3을 초과하는 경우, 그 주주는 그 초과하는 주식에 관하여는 의결권을 행사하지 못한다"고 규정하여" -/
  f4 : w.charterPools = some true
  /-- [s11] 원문: "최대주주가 아닌 원고와 그 특수관계인 등이 3%를 초과하여 소유하는 주식에 관하여 의결권을 제한한 사실" -/
  f5 : w.largest = some false
  /-- [제1심 서울중앙지방법원 2008-09-24 선고 2008가합49481 · b11] 원문: "발행주식의 총수가 10,534,427주(보통주식 10,079,660주 + 우선주식 454,767주)"
  상급심에서 파기·배척되지 않음: 원심이 제1심판결의 이유를 그대로 인용했고(a15·a16), 대법원은 원심의 사실관계를 적법하게 인정한 것으로 보았으며(s11) 주식의 수는 다투어지지 않았다. -/
  f6 : w.total = some 10534427
  /-- [제1심 서울중앙지방법원 2008-09-24 선고 2008가합49481 · b11] 원문: "발행주식의 총수가 10,534,427주(보통주식 10,079,660주 + 우선주식 454,767주)"
  상급심에서 파기·배척되지 않음: 원심이 제1심판결의 이유를 그대로 인용했고(a15·a16), 대법원은 원심의 사실관계를 적법하게 인정한 것으로 보았으며(s11) 주식의 수는 다투어지지 않았다. b31은 의결권 있는 발행주식 총수가 10,079,660주라고 했으므로 우선주식 454,767주가 의결권 없는 주식이다. -/
  f7 : w.nonvoting = some 454767
  /-- [제1심 서울중앙지방법원 2008-09-24 선고 2008가합49481 · b20] 원문: "원고(428,584주 보유) 및 그 특수관계인"
  상급심에서 파기·배척되지 않음: 원심이 제1심판결의 이유를 그대로 인용했고(a15·a16), 대법원은 원심의 사실관계를 적법하게 인정한 것으로 보았으며(s11) 주식의 수는 다투어지지 않았다. -/
  f8 : ∃ hs, w.pooledHoldings = some hs ∧ 428584 ∈ hs
  /-- [제1심 서울중앙지방법원 2008-09-24 선고 2008가합49481 · b22] 원문: "소외 4(622,950주 보유)"
  상급심에서 파기·배척되지 않음: 원심이 제1심판결의 이유를 그대로 인용했고(a15·a16), 대법원은 원심의 사실관계를 적법하게 인정한 것으로 보았으며(s11) 주식의 수는 다투어지지 않았다. b20·b21은 소외 4가 원고의 특수관계인 등에 해당한다고 했다. -/
  f9 : ∃ hs, w.pooledHoldings = some hs ∧ 622950 ∈ hs
  /-- [제1심 서울중앙지방법원 2008-09-24 선고 2008가합49481 · b31] 원문: "원고 및 그 특수관계인 등의 소유주식 1,333,334주에 대하여도 의결권 있는 발행주식 총수인 10,079,660주의 3%에 해당하는 각 302,389주로 한정하여 의결권 행사를 허용하였다"
  상급심에서 파기·배척되지 않음: 원심이 제1심판결의 이유를 그대로 인용했고(a15·a16), 대법원은 원심의 사실관계를 적법하게 인정한 것으로 보았으며(s11) 주식의 수는 다투어지지 않았다. -/
  f10 : w.allowedVotes = some 302389

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  refine (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ?_)))))))
  obtain ⟨hs, hhs, hx⟩ := hf.f8
  obtain ⟨hs', hhs', hy⟩ := hf.f9
  rw [hhs] at hhs'
  cases hhs'
  refine ⟨⟨hf.f2, hf.f4, hf.f5, _, hf.f1, by decide⟩, 10534427, 454767, hs, 302389, hf.f6, hf.f7, hhs, hf.f10, ?_⟩
  have h := two_le_cappedSum (v := 10534427 - 454767) hx hy (by decide)
  exact Nat.lt_of_lt_of_le (by decide) h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20080327
    matter := some .auditorElection
    plaintiff := some .shareholder
    charterPools := some true
    largest := some false
    total := some 10534427
    nonvoting := some 454767
    pooledHoldings := some [428584, 622950]
    allowedVotes := some 302389 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2009Da51820
