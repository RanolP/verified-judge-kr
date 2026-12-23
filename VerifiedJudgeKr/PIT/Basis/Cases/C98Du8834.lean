import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-07-07 선고 98두8834 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-07_98두8834.md` (sha256 `cdf9745c6f06319e…`).
문장 대장: `docs/pit96/ledger/98두8834.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du8834

namespace I1

/-!
## 쟁점 98두8834-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s10] 원문: "그 거래행위는 중고자동차 경매업을 영위하기 위한 정상적인 경제행위의 일환으로 이루어진 것으로서 투기성이 없다고 판단되므로, 원심이 같은 취지에서 한 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): Unlawful w(실지거래가액 과세)는 StdEra w ∧ ¬ FilingGround w ∧ (¬ DealGround w ∨ DealExcluded w)이다. 시기와 투기성 없는 거래로서 제외된다는 점(DealExcluded w)은 증명되지만, 원고들이 예정신고·확정신고를 했는지, 실지거래가액으로 신고했는지에 관한 구절이 판결문에 없어 신고 사유가 없다는 점(¬ FilingGround w)을 끌어낼 수 없다. StdEra w ∧ DealExcluded w를 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "실지거래가액으로 양도차익을 산정하여 한 이 사건 양도소득세부과처분" -/
  f1 : w.assessed = .actual
  /-- [s8] 원문: "1994. 4. 20. 뫼산주택 주식회사(아래에서는 '뫼산주택'이라 한다)에게 이 사건 토지를 43억 1,500만 원에 매도하는 것으로 매매계약을 변경하고, 1994. 5. 3. 이 사건 토지에 관하여 뫼산주택 앞으로 소유권이전등기를 넘겨주었으며" -/
  f2 : ∃ d, w.transferDate = some d ∧ 19940420 ≤ d ∧ d ≤ 19940503
  /-- [s8] 원문: "대 3,884.2㎡(약 1,174평, 아래에서는 '이 사건 토지'라 한다)" -/
  f3 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항 제2호" -/
  f4 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none
  /-- [s8] 원문: "뫼산주택 주식회사(아래에서는 '뫼산주택'이라 한다)에게 이 사건 토지를 43억 1,500만 원에 매도하는 것으로 매매계약을 변경하고" -/
  f6 : w.transferPrice = some 4315000000
  /-- [s8] 원문: "뫼산주택 주식회사(아래에서는 '뫼산주택'이라 한다)에게 이 사건 토지를 43억 1,500만 원에 매도하는 것으로" -/
  f7 : w.transferredTo = .corporation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "정상적인 경제행위의 일환으로 이루어진 것으로서 투기성이 없다고 판단되므로" -/
  a1 : w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DealExcluded w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f3⟩
  exact ⟨hS, ⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f4]⟩, by simp only [DecHas, Has, hd]; omega, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    transferDate := some 19940503
    decreeBefore := some 14467
    transferPrice := some 4315000000
    transferredTo := .corporation
    nonSpeculative := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19940503, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du8834
