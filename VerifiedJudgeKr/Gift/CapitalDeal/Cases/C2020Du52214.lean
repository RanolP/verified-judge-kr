import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-11-10 선고 2020두52214 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-11-10_2020두52214.md` (sha256 `88f5ea9de9fe8de1…`).
원심: 서울고등법원 2020-09-23 선고 2019누36669, precedent-kr `세무/하급심/서울고등법원_2020-09-23_2019누36669.md` (sha256 `bce0371828ae8d11…`).
제1심: 인천지방법원 2019-01-10 선고 2016구합50123, precedent-kr `세무/하급심/인천지방법원_2019-01-10_2016구합50123.md` (sha256 `8954008326dca803…`).
문장 대장: `docs/gift38/ledger/2020두52214.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du52214

namespace I1

/-!
## 쟁점 2020두52214-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s23] 원문: "이 사건 거래가 구 상증세법 제45조의3에 의한 증여세 과세요건을 충족하였다는 원심의 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: corp_not_holder, indirect_dominant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "헬스케어로부터 일정한 이익" -/
  f1 : w.basis = some .relatedSales
  /-- [s13] 원문: "2012. 12. 31." -/
  f2 : w.giftDate = some 20121231
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "셀트리온에 대한 직접보유비율이 가장 높은 자는 법인인 주식회사 셀트리온홀딩스"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f3 : w.topDirectIsCorp = some true
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "직접보유비율과 간접보유비율을 모두 합하여 계산한 비율이 가장 높은 개인은 원고"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f4 : w.topTotalIsTaker = some true
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "2012. 12. 31. 당시 26.74%"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f5 : w.holdingBp = some 2674
  /-- [s10] 원문: "헬스케어’라 한다)의 주식을 50% 이상 직접 보유하였다" -/
  f6 : w.takerIsHolder = some true
  /-- [s10] 원문: "헬스케어’라 한다)의 주식을 50% 이상 직접 보유하였다" -/
  f7 : ∃ p, w.takerPctInRelated = some p ∧ 50 ≤ p
  /-- [s11] 원문: "헬스케어에 대한 매출액이 차지하는 비율은 2012 사업연도에 94.56%" -/
  f8 : w.relatedSalesBp = some 9456

theorem holding (w : World) (hf : Findings w) : w.counterpartyExcluded ∨ (RelatedSalesReqs w ∧ NotSelfGift w) := by
  by_cases hx : w.counterpartyExcluded
  · exact Or.inl hx
  · obtain ⟨p, hp, h50⟩ := hf.f7
    exact Or.inr ⟨⟨⟨hf.f1, hf.f3, hf.f4, _, _, hf.f2, by decide, by decide, hf.f5, by decide⟩, ⟨_, hf.f2, by decide⟩, ⟨p, hp, Nat.le_trans (by decide) h50⟩, ⟨_, hf.f8, by decide⟩, hx⟩, ⟨Or.inl hf.f1, hf.f6⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales
    giftDate := some 20121231
    topDirectIsCorp := some true
    topTotalIsTaker := some true
    holdingBp := some 2674
    takerIsHolder := some true
    takerPctInRelated := some 50
    relatedSalesBp := some 9456 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020두52214-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s23] 원문: "이 사건 거래가 구 상증세법 제45조의3에 의한 증여세 과세요건을 충족하였다는 원심의 결론은 정당"

이 판결이 스스로 세운 법리로 증명함: corp_not_holder, indirect_dominant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "헬스케어로부터 일정한 이익" -/
  f1 : w.basis = some .relatedSales
  /-- [s13] 원문: "2013. 12. 31." -/
  f2 : w.giftDate = some 20131231
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "셀트리온에 대한 직접보유비율이 가장 높은 자는 법인인 주식회사 셀트리온홀딩스"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f3 : w.topDirectIsCorp = some true
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "직접보유비율과 간접보유비율을 모두 합하여 계산한 비율이 가장 높은 개인은 원고"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f4 : w.topTotalIsTaker = some true
  /-- [제1심 인천지방법원 2019-01-10 선고 2016구합50123 · b48] 원문: "2013. 12. 31. 당시 21.22%"
  상급심이 수긍함: [s26] "원심의 이러한 판단에 상고이유 주장과 같이 지배주주의 의미에 관한 법리를 오해하거나 대법원 판례를 위반한 잘못이 없다" -/
  f5 : w.holdingBp = some 2122
  /-- [s10] 원문: "헬스케어’라 한다)의 주식을 50% 이상 직접 보유하였다" -/
  f6 : w.takerIsHolder = some true

theorem holding (w : World) (hf : Findings w) : IndirectDominant w ∧ NotSelfGift w := by
  exact ⟨⟨hf.f1, hf.f3, hf.f4, _, _, hf.f2, by decide, by decide, hf.f5, by decide⟩, ⟨Or.inl hf.f1, hf.f6⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales
    giftDate := some 20131231
    topDirectIsCorp := some true
    topTotalIsTaker := some true
    holdingBp := some 2122
    takerIsHolder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2020Du52214
