import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-07-08 선고 2009도6968 (컴퓨터프로그램보호법위반)

원문: precedent-kr `형사/대법원/대법원_2010-07-08_2009도6968.md` (sha256 `b34581b703d79548…`).
문장 대장: `docs/copyright/ledger/2009도6968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Do6968

namespace I1

/-!
## 쟁점 2009도6968-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s15] 원문: "원심의 위와 같은 사실인정은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "설치된 업무용 컴퓨터에 컴퓨터프로그램저작물을 무단 복제하여 사용" -/
  f1 : w.copiedProgramToWorkComputer
  /-- [s14] 원문: "무단 복제" -/
  f2 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "컴퓨터프로그램저작물" -/
  a1 : w.workUndisputed
  /-- [s14] 원문: "컴퓨터프로그램저작물을 무단 복제" -/
  a2 : w.holderUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UnlawfulAct w .reproduction := by
  exact ⟨.undisputed ha.a1, .undisputed ha.a2, .programCopy hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedProgramToWorkComputer := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2009Do6968
