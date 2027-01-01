import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
문장 대장: `docs/vat17/ledger/2007두18017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du18017

namespace I1

/-!
## 쟁점 2007두18017-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s32] 원문: "안분계산하여야 한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: apportion_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "과세사업과 면세사업의 공급가액이 있는 경우에 해당하므로" -/
  f1 : w.runsTaxable = some true
  /-- [s32] 원문: "과세사업과 면세사업의 공급가액이 있는 경우에 해당하므로" -/
  f2 : w.runsExempt = some true
  /-- [s32] 원문: "과세사업과 면세사업의 공급가액이 있는 경우에 해당하므로" -/
  f3 : w.bothSupplied = some true
  /-- [s32] 원문: "부가가치세법 시행령 제61조 제1항에 따라 안분계산하여야 한다고 판단" -/
  f4 : w.appliedBase = some .supply
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.unitExemptUnder5 = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.apportionUnfit = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "가스·전기료와 건물의 관리비로서 실지 귀속을 구분할 수 없는 이 사건 공통매입세액" -/
  a1 : w.indivisible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ApportionedBy w := by
  exact ⟨hf.f1, hf.f2, ha.a1, by simp [hf.f5], by simp [hf.f6], .supply, by simp [lawfulBase, hf.f3], hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    runsTaxable := some true
    runsExempt := some true
    indivisible := True
    bothSupplied := some true
    appliedBase := some .supply }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du18017
