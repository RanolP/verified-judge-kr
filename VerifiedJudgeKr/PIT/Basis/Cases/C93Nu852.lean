import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-07-16 선고 93누852 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-16_93누852.md` (sha256 `90199ba2765f1415…`).
문장 대장: `docs/pit96/ledger/93누852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu852

namespace I1

/-!
## 쟁점 93누852-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s12] 원문: "원심판결에는 위 관계법령의 해석에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로"

**미증명** (rule_gap): 법원이 든 이유는 '제2호 각목의 유형에 해당하더라도 실지거래가액에 따른 양도차익이 기준시가에 의한 양도차익에 미치지 못하면 과세관청은 실지거래가액 적용대상에서 제외할 수 있다'는 법리인데 규칙에 없다(rules_notes의 '규칙에 없는 것'). 규칙의 Lawful w(기준시가 과세)는 StdEra w ∧ ¬ FilingGround w ∧ ¬ PublicGround w이고, 이 가운데 신고 사유가 없다는 점을 말하는 인정사실이 없다(원심은 제3호 해당 여부와 관계없이 판단했고, '신고를 하지 아니하였거나 세액을 자진납부하지 아니하였고'는 피고가 처분의 이유로 삼은 내용이며 택일적이다). 원심이 인정한 제2호 (마)목 해당(규모·부정한 방법)과 실지양도가액 171,000,000원은 파기된 원심의 판단·인정이어서 전제로 옮기지 않았다. 기준시가 원칙 시기이고 법인 등과의 거래 사유가 없으며, 신고 사유만 없으면 Lawful w라는 것을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.8.25. 소외 4, 소외 5 등에게 대금 279,900,000원에 매도하였다가" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19890825 ≤ d ∧ d ≤ 19891231
  /-- [s9] 원문: "이 사건 계쟁토지" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "그 취득및 양도가액을 국세청장이 정하는 배율에 의하여 환산한 금액으로 양도차익을 산정하여 이사건 부과처분을 한 사실" -/
  f3 : w.assessed = .standard
  /-- [s9] 원문: "1990.6.18. 원고에 대하여" -/
  f4 : w.assessDate = some 19900618
  /-- [s9] 원문: "소득세법시행령(1989.8.1.대통령령 제12767호로 개정되어 1990.12.31.대통령령 제13194호로 개정되기 전의 것, 이하 같다) 제170조 제4항" -/
  f5 : w.decreeBefore = some 13194

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ ¬ PublicGround w ∧ (¬ FilingGround w → Lawful w) := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  have hP : ¬ PublicGround w := not_public_of_date w d hd (by omega)
  refine ⟨hS, hP, fun hF => ?_⟩
  simp only [Lawful, hf.f3]
  exact Or.inl ⟨hS, hF, hP⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19891216
    assessDate := some 19900618
    decreeBefore := some 13194 }

theorem consistent : Findings model := by
  exact ⟨⟨19891216, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu852
