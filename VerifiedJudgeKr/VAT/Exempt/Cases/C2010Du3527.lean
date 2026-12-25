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

**미증명** (rule_gap): 국가의 명의·계산으로 공급했는지가 곧 다툼이다. '자신의 명의와 계산으로 공급하는 것일 뿐'은 자연공원법 규정에서 이끈 이 법원의 적용 결론이라 전제로 받으면 결론과 같다. 위탁관리 수익의 귀속을 명의·계산 주체로 옮기는 규칙이 없다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.account = some .own → ¬ GovernmentSupply w := by
  intro h hg
  rw [hg.1] at h
  cases h

#assert_no_extra_axioms partial_holding

end I1

namespace I2

/-!
## 쟁점 2010두3527-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s23] 원문: "원고가 영위하는 국립공원 내 주차장운영업이 부가가치세가 면제되는 정부업무대행단체의 면세사업에 해당하지 않는다고 본 결론은 정당하므로"

**미증명** (rule_gap): 공급일은 제1심 b9로 채워져 정부업무대행단체 면세(AgentBodyExempt)가 아님까지 증명된다. 이 법원의 결론인 ¬AgentBodyExempt가 rules.json의 taxable 목표 목록에 없어 결론 증명으로 세지 않는다(목록을 고치는 것은 사람이 정한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 국립공원 내에 주차장을 설치하고 그 운영업을 영위하는 것" -/
  f1 : w.activity = .parkingOperation
  /-- [s22] 원문: "시행규칙 조항에 따라 일단 면세사업의 범위에 포함되었다가" -/
  f2 : w.govAgentBody = true
  /-- [제1심 서울행정법원 2009-06-04 선고 2008구합46231 · b9] 원문: "2006. 7. 1.부터 2007. 9. 30.까지 발생한 각 지방사무소별 주차료 수입금액"
  상급심이 수긍함: [s23] "본 결론은 정당하므로" -/
  f3 : ∃ d, w.supplyDate = some d ∧ 20060701 ≤ d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ AgentBodyExempt w := by
  intro h
  obtain ⟨d, h1, h2⟩ := hf.f3
  obtain ⟨d2, h3, h4⟩ := h.2 hf.f1
  rw [h1] at h3
  injection h3 with h5
  subst h5
  exact Nat.not_lt.mpr h2 h4

#assert_no_extra_axioms partial_holding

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
