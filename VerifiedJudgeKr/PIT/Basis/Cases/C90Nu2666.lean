import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-08-28 선고 90누2666 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-28_90누2666.md` (sha256 `c29bc232c66e80a4…`).
문장 대장: `docs/pit96/ledger/90누2666.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu2666

namespace I2

/-!
## 쟁점 90누2666-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s17] 원문: "취득당시의 실지거래가액이 확인되지 않는 이상 위 소득세법시행령 제170조 제4항 제3호를 적용할 수 없고 기준시가에 의하여 양도차익을 산정할 수 밖에 없으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawAsOf = none
  /-- [s13] 원문: "이 사건 토지의 취득 및 양도에 관한 거래확인서" -/
  f4 : w.asset = .realty
  /-- [s13] 원문: "그해 6.29. 수정신고시에 이 사건 토지의 취득 및 양도에 관한 거래확인서에 및 매매계약서 등을 지출하였음이 명백하므로" -/
  f5 : w.docsByFinalDeadline = true
  /-- [s17] 원문: "취득당시의 실지거래가액이 확인되지 않는 이상" -/
  f6 : w.acqPrice = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원심이 그 취득당시의 실지거래가액을 확인할 수 있는 신빙성 있는 증빙자료가 되지 못한다고 판단하였음은 정당하다" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro h
  have h2 := h.2
  simp [LawHas, Has, hf.f1, hf.f2, hf.f3] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docsByFinalDeadline := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C90Nu2666
