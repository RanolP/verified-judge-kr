import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2006-07-06 선고 2005두11128 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-06_2005두11128.md` (sha256 `57caece10ed3b30e…`).
문장 대장: `docs/acq10/ledger/2005두11128.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2005Du11128

namespace I1

/-!
## 쟁점 2005두11128-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s9] 원문: "이 사건 부과처분은 그 중 등록세의 세율을 1000분의 30으로 조정한 부분을 제외한 나머지 처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: limited_list
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 1. 5. 법률 제7332호로 개정되기 전의 것) 제111조" -/
  f1 : w.lawBefore = some 7332
  /-- [s9] 원문: "이 사건 부동산을 증여받은 뒤" -/
  f2 : w.cause = some .gift
  /-- [s9] 원문: "신고·납부할 때 신고한 취득가액이 이 사건 부동산의 시가표준액인 1,089,962,175원" -/
  f3 : w.filed = some true ∧ w.reportedAmt = some 1089962175 ∧ w.standardAmt = some 1089962175
  /-- [s9] 원문: "피고가 증여계약서 등을 통하여 확인된 위 승계된 채무의 합계액을 사실상의 취득가격으로 보아 이를 과세표준으로 하여 한 이 사건 부과처분" -/
  f4 : w.basis = some .actual ∧ w.deed = some .contract
  /-- [s9] 원문: "임차보증금 반환채무 및 대출금반환채무 합계 1,312,779,000원을 승계하기로 하고" -/
  f5 : w.basisAmount = some 1312779000
  /-- [s9] 원문: "원고가 원고의 아버지인 소외인으로부터" -/
  f6 : w.fromState = some false ∧ w.imported = some false ∧ w.publicSale = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "지방세법 제111조 제5항 각 호의 요건에도 해당하지 아니함에도 불구하고" -/
  a1 : ¬ GroundMet w .judgment ∧ ¬ GroundMet w .corpBooks

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBaseBarred w := by
  apply actualBaseBarred_of_no_ground w (by simp [OldRegime, lawOff, hf.f1]) hf.f4.1
  intro ⟨_, g, hg⟩
  cases g with
  | state => simp [GroundMet, hf.f6.1] at hg
  | imported => simp [GroundMet, hf.f6.2.1] at hg
  | publicSale => simp [GroundMet, hf.f6.2.2] at hg
  | judgment => exact ha.a1.1 hg
  | corpBooks => exact ha.a1.2 hg
  | report => simp [GroundMet, lawOn, hf.f1] at hg
  | deed => simp [GroundMet, lawOn, lawOff, hf.f1] at hg
  | corpAcquirer => simp [GroundMet, lawOn, lawOff, hf.f1] at hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7332
    cause := some .gift
    filed := some true
    reportedAmt := some 1089962175
    standardAmt := some 1089962175
    basis := some .actual
    deed := some .contract
    basisAmount := some 1312779000
    fromState := some false
    imported := some false
    publicSale := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, GroundMet, JudgmentOk]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2005Du11128
