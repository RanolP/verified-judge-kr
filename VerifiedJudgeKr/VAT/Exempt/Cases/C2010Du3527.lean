import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2012-10-25 선고 2010두3527 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-25_2010두3527.md` (sha256 `b942c82c71fd9dd8…`).
원심: 서울고등법원 2010-01-20 선고 2009누19184, precedent-kr `세무/하급심/서울고등법원_2010-01-20_2009누19184.md` (sha256 `f7b1173eb51b5111…`).
제1심: 서울행정법원 2009-06-04 선고 2008구합46231, precedent-kr `세무/하급심/서울행정법원_2009-06-04_2008구합46231.md` (sha256 `5a0c71f5e66b39cc…`).
문장 대장: `docs/vat26/ledger/2010두3527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2010Du3527

namespace I1

/-!
## 쟁점 2010두3527-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "부가가치세 면제 대상에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: ownAccountByRevenue, stateNameAccount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2009-06-04 선고 2008구합46231 · b9] 원문: "원고 산하 전국 26개 지방사무소가 각 국립공원 내에 주차장을 설치하여 사용료를 직접 징수하면서"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했고(a10) 징수 사실은 상고이유로 다투지 않았다. 다툼은 그것이 국가의 공급인지였다(s12). -/
  f1 : w.collectsFeesItself = true
  /-- [제1심 서울행정법원 2009-06-04 선고 2008구합46231 · b25] 원문: "그에 따른 수익이 전액 원고에게 귀속되고"
  상급심이 수긍함: [s13] "같은 취지의 원심판단은 정당하고" -/
  f2 : w.keepsAllRevenue = true

theorem holding (w : World) (hf : Findings w) : ¬ GovernmentSupply w := by
  intro hg
  exact hg.2.1 ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    collectsFeesItself := true
    keepsAllRevenue := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두3527-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s23] 원문: "원고가 영위하는 국립공원 내 주차장운영업이 부가가치세가 면제되는 정부업무대행단체의 면세사업에 해당하지 않는다고 본 결론은 정당하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 국립공원 내에 주차장을 설치하고 그 운영업을 영위하는 것" -/
  f1 : w.activity = .parkingOperation
  /-- [제1심 서울행정법원 2009-06-04 선고 2008구합46231 · b25] 원문: "조세특례제한법상 정부업무대행단체라고 할 것인데"
  상급심에서 파기·배척되지 않음: 원고가 정부업무대행단체라는 점은 상고이유에서 다투어지지 않았고(다툼은 주차장운영업 제외), 원심은 제1심을 인용했으며(a10) 대법원 [s23]이 그 전제 위에서 결론을 수긍했다. -/
  f2 : w.govAgentBody = true
  /-- [제1심 서울행정법원 2009-06-04 선고 2008구합46231 · b9] 원문: "2006. 7. 1.부터 2007. 9. 30.까지 발생한 각 지방사무소별 주차료 수입금액"
  상급심에서 파기·배척되지 않음: 과세된 주차료의 기간은 처분 내용으로 다투어지지 않았다. 원심은 제1심 이유를 인용했고(a10) 파기되지 않았다. -/
  f3 : ∃ d, w.supplyDate = some d ∧ 20060701 ≤ d

theorem holding (w : World) (hf : Findings w) : ¬ AgentBodyExempt w := by
  intro h
  obtain ⟨d, h1, h2⟩ := hf.f3
  rcases h.2 hf.f1 with ⟨d2, h3, h4⟩ | ⟨h3, _⟩
  · rw [h1] at h3
    injection h3 with h5
    subst h5
    exact Nat.not_lt.mpr h2 h4
  · rw [h1] at h3
    cases h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .parkingOperation
    govAgentBody := true
    supplyDate := some 20060701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2010Du3527
