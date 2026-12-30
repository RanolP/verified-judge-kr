import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-12-10 선고 93누10736 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-12-10_93누10736.md` (sha256 `b37127a513b2c4d3…`).
문장 대장: `docs/devcharge5/ledger/93누10736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu10736

namespace I1

/-!
## 쟁점 93누10736-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s9] 원문: "준공인가된 날을 개발사업완료시점으로 본 원심판단은 옳고"

**미증명** (no_facts): 준공인가 전에 분양 등 처분을 하지 않았다는 사실(saleEarlier = some false)이 원고의 주장 구절(s9 "분양 등 처분을 하지 않았으므로 … 원고의 주장")에만 나오고 법원이 인정한 사실로 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1993.6.11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true
  /-- [s9] 원문: "준공인가된 날을 개발사업완료시점으로 본 원심판단" -/
  f2 : w.assumedEnd = some .approval

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    assumedEnd := some .approval }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu10736
