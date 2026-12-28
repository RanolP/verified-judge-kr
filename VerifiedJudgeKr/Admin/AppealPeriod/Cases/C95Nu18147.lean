import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1996-03-08 선고 95누18147 (이주자택지매매계약해제처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-03-08_95누18147.md` (sha256 `a0169e32118446ba…`).
문장 대장: `docs/admappeal27/ledger/95누18147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu18147

namespace I1

/-!
## 쟁점 95누18147-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s9] 원문: "그 처분이 있은 날로부터 3월이 경과한 뒤에 행정심판이 제기됨으로써 제소요건을 갖추지 못하여 부적법하다고 한 원심판단은 옳고"

**미증명** (no_facts): 택지개발촉진법이 있은 날부터 3월로 정했으면 불고지여도 3월 안에 청구해야 한다는 법리는 규칙(actedMonths)에 있으나, 처분일과 청구일이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 원고들과의 이 사건 이주자택지 매매계약을 해제한 이 사건 처분" -/
  f1 : w.thirdParty = some false
  /-- [s9] 원문: "그 처분이 있은 날로부터 3월이 경과한 뒤에" -/
  f2 : w.actedMonths = some 3

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdParty := some false
    actedMonths := some 3 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu18147
