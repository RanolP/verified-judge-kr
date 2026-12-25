import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-12-09 선고 2003두278 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-09_2003두278.md` (sha256 `7e025f516f05d97a…`).
문장 대장: `docs/cit40/ledger/2003두278.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du278

namespace I2

/-!
## 쟁점 2003두278-2 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s12] 원문: "원심의 위와 같은 인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (rule_gap): 사채할인발행차금을 상환기간에 안분해 손금산입하는 규칙이 없다. 사업연도 기간도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 1990.부터 1995.까지 사채를 할인발행하면서" -/
  f1 : w.item = .cost
  /-- [s11] 원문: "이 사건 처분을 한 사실" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .cost
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2003Du278
