import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2013-07-25 선고 2013두6435 (퇴직연금등감액지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-07-25_2013두6435.md` (sha256 `88d0d4174a43820a…`).
문장 대장: `docs/opens65/ledger/2013두6435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2013Du6435

namespace I1

/-!
## 쟁점 2013두6435-1 — 검증용(사후 검증)

법원의 결론: 문제된 급여분을 감액할 수 있다
[s16] 원문: "원심의 위와 같은 조치는 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 원고의 범행과 형, 문제된 급여의 종류와 지급 시기를 말하는 문장이 없다. 2008. 12. 31.까지 구법을 적용한다는 법리는 규칙에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고가 2007. 12. 29. 당연퇴직할 당시" -/
  f1 : w.exit = some (.byLaw 20071229)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exit := some (.byLaw 20071229) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2013Du6435
