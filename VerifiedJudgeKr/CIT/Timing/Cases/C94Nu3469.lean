import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1995-07-14 선고 94누3469 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-07-14_94누3469.md` (sha256 `6a4d474a600a17ea…`).
문장 대장: `docs/cit40/ledger/94누3469.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C94Nu3469

namespace I2

/-!
## 쟁점 94누3469-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 작업진행률을 계산할 수 없을 때 지급약정에 따라 받은 대가를 기준으로 한다는 규칙이 없다. 1986 사업연도의 기간도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "구 법인세법 제17조 제8항 소정의 장기도급계약에 해당" -/
  f1 : w.item = Item.progress

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.progress }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C94Nu3469
