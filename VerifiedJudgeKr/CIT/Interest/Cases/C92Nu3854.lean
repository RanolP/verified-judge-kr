import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-11-10 선고 92누3854 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-11-10_92누3854.md` (sha256 `0feb7ecd22f2bed8…`).
문장 대장: `docs/cit28/ledger/92누3854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C92Nu3854

namespace I1

/-!
## 쟁점 92누3854-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s11] 원문: "같은 취지의 원심판단은 정당하고"

**미증명** (rule_gap): "인허가받은 사업의 시행기간 안의 준비작업은 업무 범위"라는 법리를 담으려면 문제된 사업연도가 시행기간 안이라는 사실이 필요한데 판결문에 사업연도가 없다. 남는 구절은 "업무에 직접 사용하지 아니하는 부동산이라고 단정할 수 없다"뿐이라 판단 전제로 받으면 결론의 반복이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산이라고 한다)를 취득한 후" -/
  f1 : w.ground = .unused

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C92Nu3854
