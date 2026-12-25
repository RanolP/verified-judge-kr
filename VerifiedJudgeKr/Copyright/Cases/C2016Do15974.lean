import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2019-05-10 선고 2016도15974 (저작권법위반[저작권법 제2조 제22호 후문이 규정하는 건축물 관련 복제규정의 성격])

원문: precedent-kr `형사/대법원/대법원_2019-05-10_2016도15974.md` (sha256 `540ea1f495fcf1e1…`).
문장 대장: `docs/copyright/ledger/2016도15974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Do15974

namespace I1

/-!
## 쟁점 2016도15974-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s12] 원문: "피해자의 저작재산권을 침해하였다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: sculpture_copy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 조형물을 제작하였다고 보아" -/
  f1 : w.madeSculptureFromDrawing
  /-- [s15] 원문: "허락을 받지 않은 채" -/
  f2 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피해자의 원심 판시 이 사건 도안" -/
  a1 : w.workUndisputed
  /-- [s12] 원문: "피해자의 원심 판시 이 사건 도안" -/
  a2 : w.holderUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : UnlawfulAct w .reproduction := by
  exact ⟨.undisputed ha.a1, .undisputed ha.a2, .sculpture hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeSculptureFromDrawing := True
    holderLicense := False
    workUndisputed := True
    holderUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2016Do15974
