import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1984-07-10 선고 83누316 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-07-10_83누316.md` (sha256 `00f75d085a471c04…`).
문장 대장: `docs/acq10/ledger/83누316.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C83Nu316

namespace I1

/-!
## 쟁점 83누316-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s15] 원문: "그 취득세과세표준액은 사실상의 취득가액에 의하여야 한다고 판단한 원심의 조치는 정당하고"

**미증명** (no_facts): 판결문에 취득일(또는 적용 법률의 판 표기)이 없어 법인장부 사유가 있던 시기(법률 제2593호, 1973. 4. 1. 이후)의 취득인지 정할 수 없고, 처분이 과세표준으로 삼은 가액의 종류를 직접 말하는 문장도 없다. 그 시기의 법이 적용된다는 조건 아래 법인장부 사유가 충족된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "원고작성의 건설가계정장부" -/
  f3 : w.corpBooks = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고작성의 건설가계정장부에 의하여 그 취득가액이 입증된 이상" -/
  a1 : w.booksProve

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : lawOn w 2593 19730401 → GroundMet w .corpBooks := by
  intro h
  exact ⟨h, hf.f3, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    corpBooks := some true
    booksProve := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C83Nu316
