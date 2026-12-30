import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-07-16 선고 2025다210870 (임금)

원문: precedent-kr `민사/대법원/대법원_2025-07-16_2025다210870.md` (sha256 `b8adf89f84c64fe8…`).
문장 대장: `docs/minwage6/ledger/2025다210870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2025Da210870

namespace I1

/-!
## 쟁점 2025다210870-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "원심이 설시한 사정만으로는 2017년 소정근로시간 단축 합의가 탈법행위에 해당하여 무효라고 단정하기 어렵다"

**미증명** (court_undetermined): 무효라고 단정하기 어렵다고 하여 원심을 파기했을 뿐 합의가 유효하다고 판단하지는 않았다(s22, s26). 근무여건이 달라졌을 가능성도 존재한다고만 했다(s21).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "택시운전근로자들의 실제 근무여건의 변화로 인하여 소정근로시간 단축 합의에" -/
  f1 : w.taxi = some true
  /-- [s17] 원문: "피고가 소재한 서울특별시 지역에" -/
  f2 : w.region = some .metro
  /-- [s18] 원문: "2017년 임금협정을 통해 추가로 1시간이 단축되었을" -/
  f3 : w.shortened = some true
  /-- [s18] 원문: "2015년 임금협정에서 종전 6시간 40분에서 6시간으로 40분 단축되었을" -/
  f4 : w.priorDayMin = some 360

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    shortened := some true
    priorDayMin := some 360 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2025Da210870
