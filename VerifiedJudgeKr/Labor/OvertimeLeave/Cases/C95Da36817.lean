import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-05-28 선고 95다36817 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1996-05-28_95다36817.md` (sha256 `26ff249a67eeb749…`).
문장 대장: `docs/overt56/ledger/95다36817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C95Da36817

namespace I1

/-!
## 쟁점 95다36817-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "통상임금에 해당하는 임금이라 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: varies_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일반승무원의 경우 월간 실제 승무시간이 최저 승무시간인 30시간 이상인 경우에 한하여 지급되고" -/
  f1 : w.variesWithActual = some true
  /-- [s3] 원문: "서울고법 1995. 7. 7. 선고" -/
  f2 : w.lowerRuling = some 19950707
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.parallel = none

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨⟨Or.inr ⟨_, hf.f2, by decide⟩, by simp [hf.f3]⟩, Or.inr (Or.inr (Or.inr hf.f1))⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    variesWithActual := some true
    lowerRuling := some 19950707 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C95Da36817
