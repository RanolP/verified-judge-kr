import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-12-27 선고 91누4393 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-27_91누4393.md` (sha256 `36d7aedd411c814a…`).
문장 대장: `docs/pit96/ledger/91누4393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C91Nu4393

namespace I1

/-!
## 쟁점 91누4393-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s8] 원문: "기록에 의하면 원심의 사실인정은 정당하고 거기에 소론과 같은 심리미진, 채증법칙 위배"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 부동산의 양도에 관한 자산양도차익예정신고를 실지거래가액에 의하여 신고함에 있어서" -/
  f1 : w.prelim = .actual
  /-- [s8] 원문: "이 사건 부동산의 아파트" -/
  f2 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 위 신고시 제출한 매매계약서 등의 내용에 의하여 그 매도한 실지양도가액이 확인된다고 볼 수 없으므로" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro h
  have h2 := h.2
  simp [LawHas, Has, hf.f3, hf.f4, hf.f5] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prelim := .actual }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C91Nu4393
