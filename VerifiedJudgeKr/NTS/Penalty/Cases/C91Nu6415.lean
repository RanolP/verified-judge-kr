import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1992-02-25 선고 91누6415 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-25_91누6415.md` (sha256 `b9bd1111da741631…`).
문장 대장: `docs/nts48/ledger/91누6415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C91Nu6415

namespace I4

/-!
## 쟁점 91누6415-4 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s16] 원문: "원심의 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고가 과세특례자로 변경된 후" -/
  f1 : w.convertedToSimplified = true
  /-- [s14] 원문: "피고가 원고에게 과세유형의 전환사실을 통지하지 아니하고" -/
  f2 : w.transitionNoticed = some false
  /-- [s16] 원문: "신고 납부하여야 할 의무를 이행하지 아니하였다" -/
  f3 : w.reportedShort = true

theorem holding (w : World) (hf : Findings w) : NotExcusing w .noTransitionNotice := by
  exact .noNotice hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convertedToSimplified := true
    transitionNoticed := some false
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Penalty.Cases.C91Nu6415
