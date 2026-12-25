import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-10-04 선고 2018두44753 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-10-04_2018두44753.md` (sha256 `9a0b47354fdb6e55…`).
문장 대장: `docs/acq7/ledger/2018두44753.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2018Du44753

namespace I1

/-!
## 쟁점 2018두44753-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s44] 원문: "간주취득세 납세의무를 부담하는 과점주주에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (other): 다툼은 채권단에 처분권·의결권을 넘긴 취득으로 지배권이 실질적으로 늘었는지이다. ¬canExercise는 그 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식’이라고 한다)를 매수하였고" -/
  f1 : w.subject = .shares
  /-- [s13] 원문: "이 사건 주식’이라고 한다)를 매수하였고" -/
  f2 : w.sharesAcquired
  /-- [s13] 원문: "59.96%에서" -/
  f3 : w.ratioBefore = 5996
  /-- [s13] 원문: "76.2%로" -/
  f4 : w.ratioAfter = 7620

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True
    ratioBefore := 5996
    ratioAfter := 7620 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2018Du44753
