import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1984-04-24 선고 83누11 (법인세·방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누11.md` (sha256 `aadb6e86ebd8c14c…`).
문장 대장: `docs/cit40/ledger/83누11.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C83Nu11

namespace I1

/-!
## 쟁점 83누11-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 착오로 익금 신고해 유보한 금액은 이후 사업연도의 손금이 아니라 당초 사업연도를 경정할 문제라는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "제100기 사업년도(1979.1.1 - 같은해 12.31)" -/
  f1 : w.yStart = some 19790101
  /-- [s12] 원문: "제100기 사업년도(1979.1.1 - 같은해 12.31)" -/
  f2 : w.yEnd = some 19791231
  /-- [s12] 원문: "피고가 이를 손금 부인" -/
  f3 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 19790101
    yEnd := some 19791231
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C83Nu11
