import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2026-08-12 선고 2022두42020 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두42020.md` (sha256 `fa64cbec17b429a7…`).
문장 대장: `docs/cit40/ledger/2022두42020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2022Du42020

namespace I2

/-!
## 쟁점 2022두42020-2 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 약정 이자지급일의 날짜와 2015 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이자를 지급받기로 약정한" -/
  f1 : w.item = Item.interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2022Du42020
