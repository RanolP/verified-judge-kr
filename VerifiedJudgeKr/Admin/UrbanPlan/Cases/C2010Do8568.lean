import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2011-11-24 선고 2010도8568 (국토의계획및이용에관한법률위반·건축법위반)

원문: precedent-kr `형사/대법원/대법원_2011-11-24_2010도8568.md` (sha256 `0c332d70feef1baf…`).
문장 대장: `docs/plan48/ledger/2010도8568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2010Do8568

namespace I1

/-!
## 쟁점 2010도8568-1 — 보정용

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s17] 원문: "원심의 위와 같은 판단은 정당한 것으로서 수긍할 수 있고"

**미증명** (no_facts): 원심이 인정한 행위의 내용이 "그 판시와 같은 사실"로만 적혀 있어 행위의 종류·형상 변경을 말하는 인정사실이 없다. 순환: "토지의 형질변경행위 내지 공작물의 설치행위에 해당한다"는 다툰 점에 대한 판단이라 act의 출처로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고인들의 개발행위가 국토계획법상 개발행위의 허가대상인" -/
  f1 : w.law = some .land
  /-- [s14] 원문: "자신들의 개발행위에 대하여 국토계획법상 개발행위의 허가를 받거나 건축법상 가설건축물의 축조신고를 하지 아니한 사실이 인정되므로" -/
  f2 : w.permitted = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    permitted := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2010Do8568
