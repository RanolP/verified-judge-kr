import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-01-28 선고 93누15090 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-01-28_93누15090.md` (sha256 `8405a0a0f630992e…`).
문장 대장: `docs/pit96/ledger/93누15090.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu15090

namespace I1

/-!
## 쟁점 93누15090-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "피고가 실지거래가액에 의하지 아니하고 기준시가에 의하여 이 사건 부과처분을 한 것은 결국 위 거래를 실지거래가액의 적용대상에서 제외시킨다는 취지에서 한 것으로 볼 수 있어 위법하다고 할 수 없으며"

**미증명** (rule_gap): 법원의 이유는 '제2호 각 목의 유형에 해당해도 실지거래가액에 따른 양도차익이 기준시가에 의한 양도차익에 미치지 못하면 과세관청이 실지거래가액 적용대상에서 제외할 수 있다'는 법리인데 규칙에 없다(rules_notes '규칙에 없는 것'). 규칙의 Lawful w(기준시가)는 ¬ FilingGround w가 필요한데, 판결문에는 신고를 하지 않았다는 구절만 있고 확정신고기한까지 증빙서류를 제출하지 않았다는 구절이 없어(docsByFinalDeadline) 이것도 세울 수 없다. 법원은 실지거래가액이 확인되는지는 관계가 없다고 하여 원심의 실지양도가액 미확인 인정도 받아들이지 않았다. 기준시가 원칙 시기, 법인 등 거래 사유 없음, 1년 이내 양도 유형 해당, 무신고는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 잔금지급일을 1989.8.4.로 정하였다는 것이고, 원심이 확정한 사실에 의하면 그 소유권이전등기도 같은 날 마쳐졌다는 것이어서(따라서 잔금도 그 무렵 청산된 것으로 보인다) 위 양도행위에 대하여는 1989.8.1.부터 시행된 위 개정후의 소득세법시행령이 적용되어야 하는 것이고" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19890801 ≤ d ∧ d ≤ 19891231
  /-- [s10] 원문: "원고 스스로 양도차익예정신고나 확정신고를 하지 않고" -/
  f2 : w.prelim = .none
  /-- [s10] 원문: "원고 스스로 양도차익예정신고나 확정신고를 하지 않고" -/
  f3 : w.final = .none
  /-- [s10] 원문: "피고가 실지거래가액에 의하지 아니하고 기준시가에 의하여 이 사건 부과처분을 한 것" -/
  f4 : w.assessed = .standard
  /-- [s10] 원문: "이 사건 부동산을 매매함에 있어서" -/
  f5 : w.asset = .realty
  /-- [s8] 원문: "원고가 부동산을 취득한 후 1년 이내에 단기전매한 것은 사실이고" -/
  f6 : ∃ a t, w.acqDate = some a ∧ w.transferDate = some t ∧ a ≤ t ∧ t < a + 10000
  /-- [m1] 원문: "같은법시행령 (1989.12.30. 대통령령 제12877호로 개정되기 전의 것) 제170조 제4항 제2호, 제3호" -/
  f7 : w.decreeBefore = some 12877
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ ¬ PublicGround w ∧ DealKind w ∧ NoFiling w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  obtain ⟨a, t, hacq, ht, h3, h4⟩ := hf.f6
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f5⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f7]⟩
  refine ⟨hS, not_public_of_date w d hd h1, ?_, hf.f2, hf.f3⟩
  exact .specOneYear hB (by simp only [DecHas, Has, hd]; omega) hf.f5 ⟨a, t, hacq, ht, h3, h4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890804
    acqDate := some 19890201
    decreeBefore := some 12877 }

theorem consistent : Findings model := by
  exact ⟨⟨19890804, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, ⟨19890201, 19890804, rfl, rfl, by decide, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu15090
