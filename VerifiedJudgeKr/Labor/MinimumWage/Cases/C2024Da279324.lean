import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2026-10-01 선고 2024다279324 (임금)

원문: precedent-kr `민사/대법원/대법원_2026-10-01_2024다279324.md` (sha256 `cd274b648a099916…`).
문장 대장: `docs/minwage6/ledger/2024다279324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da279324

namespace I1

/-!
## 쟁점 2024다279324-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "2010년 소정근로시간 단축 합의가 탈법행위에 해당한다는 예외적인 사정이 충분히 증명되었다고 보기는 어려울 것이다"

**미증명** (court_undetermined): 무효라고 본 원심을 파기했으나 "증명되었다고 보기는 어려울 것"이라고만 하고 다시 심리하게 했다(s21, s27, s29). 유효하다고 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소속 택시운전근로자들의 소정근로시간을" -/
  f1 : w.taxi = some true
  /-- [s19] 원문: "2010. 7. 1.부터 피고가 소재한 청주시 지역에 시행되었다" -/
  f2 : w.region = some .city
  /-- [s20] 원문: "소속 택시운전근로자들의 소정근로시간을 1일 6시간(1일 2교대, 이하 같다)으로 단축하였다" -/
  f3 : w.shortened = some true
  /-- [s20] 원문: "2009년 임금협정에서는 소정근로시간이 1일 6시간 50분으로 정하여졌는데" -/
  f4 : w.priorDayMin = some 410

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    shortened := some true
    priorDayMin := some 410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다279324-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "2015년 소정근로시간 단축 합의 또한 탈법행위에 해당한다는 예외적인 사정이 충분히 증명되지 않았다고 볼 여지가 크다"

**미증명** (court_undetermined): 무효라고 본 원심을 파기했으나 "볼 여지가 크다"고만 하고 다시 심리하게 했다(s23, s27, s29). 유효하다고 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소속 택시운전근로자들의 소정근로시간을" -/
  f1 : w.taxi = some true
  /-- [s19] 원문: "2010. 7. 1.부터 피고가 소재한 청주시 지역에 시행되었다" -/
  f2 : w.region = some .city
  /-- [s22] 원문: "피고는 2015년 임금협정을 통해 소정근로시간을 1일 4시간으로 단축하였다" -/
  f3 : w.shortened = some true
  /-- [s20] 원문: "2010년 임금협정을 통해 소속 택시운전근로자들의 소정근로시간을 1일 6시간" -/
  f4 : w.priorDayMin = some 360

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .city
    shortened := some true
    priorDayMin := some 360 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2024Da279324
