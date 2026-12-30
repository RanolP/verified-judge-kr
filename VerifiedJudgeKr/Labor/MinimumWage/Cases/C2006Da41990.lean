import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2006-11-23 선고 2006다41990 (임금)

원문: precedent-kr `민사/대법원/대법원_2006-11-23_2006다41990.md` (sha256 `f152d789f3c99e47…`).
문장 대장: `docs/minwage6/ledger/2006다41990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2006Da41990

namespace I1

/-!
## 쟁점 2006다41990-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원고들의 점심·저녁식사 및 심야시간의 근무실태에 대하여 구체적으로 심리해 본 후"

**미증명** (court_undetermined): 이 법원은 휴게시간 6시간을 뺀 18시간이라는 원심 인정이 심리 미진이라고 하면서도 몇 시간이 근로시간인지 정하지 않고 환송했다. 쟁점도 식사·수면시간이 지휘·감독 아래의 근로시간인지이고, 규칙에는 휴게시간과 근로시간을 가르는 법리와 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "격일제 형식으로 아파트 경비업무를 수행하여 온 원고(선정당사자) 및 선정자들" -/
  f1 : w.taxi = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2006Da41990
