import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-07-11 선고 2024다206166 (임금·미납금)

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2024다206166_206173.md` (sha256 `1dac3d05ff71cf85…`).
문장 대장: `docs/minwage6/ledger/2024다206166.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da206166

namespace I1

/-!
## 쟁점 2024다206166-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s40] 원문: "2013년 및 2015년의 소정근로시간 단축 합의는 이 사건 특례조항의 적용을 잠탈하기 위한 탈법행위로 볼 여지가 있다"

**미증명** (court_undetermined): 탈법행위로 볼 여지가 있다고만 하고 환송했다(s40, s44). 상당한 불일치가 추단된다는 설시(s36)는 이 쟁점에서 다툰 평가라 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "원고(반소피고, 이하 ‘원고’라고 한다)와 같은 대전광역시 소재 택시운전근로자" -/
  f1 : w.taxi = some true
  /-- [s36] 원문: "대전광역시 소재 택시운전근로자" -/
  f2 : w.region = some .metro
  /-- [s37] 원문: "정액사납금제하에서 근무하는 택시운전근로자들이" -/
  f3 : w.fixedQuota = some true
  /-- [s32] 원문: "1일 소정근로시간을 기존 6시간 40분에서 35%를 줄여 4시간 20분으로 정하는 내용의 임금협정을 체결하였다" -/
  f4 : w.shortened = some true
  /-- [s30] 원문: "2009년 임금협정은 1일 소정근로시간을 6시간 40분으로 명시하고 있고" -/
  f5 : w.priorDayMin = some 400

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    region := some .metro
    fixedQuota := some true
    shortened := some true
    priorDayMin := some 400 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2024Da206166
