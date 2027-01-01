import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2016-01-28 선고 2015두52241 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-28_2015두52241.md` (sha256 `f2ddfd9af4f90c84…`).
문장 대장: `docs/gift35/ledger/2015두52241.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2015Du52241

namespace I1

/-!
## 쟁점 2015두52241-1 — 검증용(사후 검증)

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s31] 원문: "원심이 같은 취지에서 소외 1이 원고 1의 특수관계자에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: controlled_employee, own_stake
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2011. 12. 31. 법률 제11130호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2011. 12. 31. 법률 제11130호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 11130
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2010. 12. 30. 대통령령 제22579호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 22579
  /-- [s29] 원문: "① 원고 1은 2010. 12. 30. 이 사건 회사의 부사장인 소외 1로부터 위 회사의 주식 9,600주를 양수하고" -/
  f4 : w.dealDate = some 20101230 ∧ w.direction = .lowPurchase
  /-- [s29] 원문: "① 원고 1은 2010. 12. 30. 이 사건 회사의 부사장인 소외 1로부터 위 회사의 주식 9,600주를 양수하고, 원고 2는 같은 날 위 회사의 이사인 소외 2로부터 위 회사의 주식 8,080주를 양수한 사실, ② 그 당시 원고 1은 위 회사의 발행주식 200,000주 중 21,280주(약 10.6%)를 보유하고 있었고, 원고들과 상증세법 시행령 제19조 제2항 제1호의 친족 관계에 있는 소외 3, 소외 4 및 소외 5가 합계 132,480주(약 66.2%)를 보유하고 있었으나" -/
  f5 : Tie.officerOfInvestee (some 1064) (some 7688) ∈ w.ties

theorem holding (w : World) (hf : Findings w) : Related w := by
  refine ⟨.officerOfInvestee (some 1064) (some 7688), hf.f5, ?_⟩
  simp [TieQualifies, NewAct, hf.f1, Art19, hf.f3, StakeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11130
    decreeBefore := some 22579
    dealDate := some 20101230
    ties := [.officerOfInvestee (some 1064) (some 7688)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두52241-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s30] 원문: "원고 2가 위 회사의 주주가 아닌 이상 소외 2는 원고 2의 특수관계자에 해당하지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: own_stake
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2011. 12. 31. 법률 제11130호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2011. 12. 31. 법률 제11130호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 11130
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2010. 12. 30. 대통령령 제22579호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 22579
  /-- [s29] 원문: "원고 2는 같은 날 위 회사의 이사인 소외 2로부터 위 회사의 주식 8,080주를 양수한 사실, ② 그 당시 원고 1은 위 회사의 발행주식 200,000주 중 21,280주(약 10.6%)를 보유하고 있었고, 원고들과 상증세법 시행령 제19조 제2항 제1호의 친족 관계에 있는 소외 3, 소외 4 및 소외 5가 합계 132,480주(약 66.2%)를 보유하고 있었으나, 원고 2는 위 회사의 주주가 아니었던 사실" -/
  f4 : ∃ t, w.grounds = [.direct (.officerOfInvestee (some 0) t)]

theorem holding (w : World) (hf : Findings w) : GroundsFail w := by
  obtain ⟨t, ht⟩ := hf.f4
  refine ⟨by simp [ht], ?_⟩
  intro g hg
  simp [ht] at hg
  subst hg
  refine ⟨hf.f1, ?_⟩
  cases t <;> simp [TieQualifies, Art19, Art2_2, hf.f3, StakeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11130
    decreeBefore := some 22579
    grounds := [.direct (.officerOfInvestee (some 0) (some 6624))] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨some 6624, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C2015Du52241
