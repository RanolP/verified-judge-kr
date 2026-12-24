import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1979-12-11 선고 79누286 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-12-11_79누286.md` (sha256 `abc902463a77a2da…`).
문장 대장: `docs/nts48/ledger/79누286.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C79Nu286

namespace I1

/-!
## 쟁점 79누286-1 — hold-out(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s14] 원문: "같은 법 4조 3항에 의한 가산세를 부과할 수는 없다"

**미증명** (rule_gap): 다툼: 담당공무원의 권장·지도에 따른 허위신고에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심 인정을 수긍해 정당한 사유가 있다고 한 것이 곧 결론이다. 공무원의 지도를 따르면 정당한 사유라는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "담당공무원이 같은 법 시행에 따른 제반 사고를 독려함에 있어 절차를 잘 알지 못하고 원고에 권장 지도함에 따라 그렇게 된 것" -/
  f1 : w.advisedByOfficial = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    advisedByOfficial := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C79Nu286
