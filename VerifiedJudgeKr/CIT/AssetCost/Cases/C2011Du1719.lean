import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2014-03-27 선고 2011두1719 (법인세등경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-03-27_2011두1719.md` (sha256 `88fc2947d5e31767…`).
문장 대장: `docs/cit41/ledger/2011두1719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2011Du1719

namespace I1

/-!
## 쟁점 2011두1719-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s16] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 간다"

**미증명** (rule_gap): 다툼은 합병 취득 주식에 분담금을 부대비용으로 더할 수 있는가다. 취득 방법을 가리지 않는다는 법리를 규칙으로 두어도 "그 분담금은 주식을 취득하기 위한 비용"이라는 원심의 판단을 전제로 받아야 하고, 그 판단이 곧 결론이다. 취득을 위한 지출인지 가르는 조문·일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "당초 정한 합병비율에 따라 이 사건 주식을 취득하게 된" -/
  f1 : w.method = .mergerShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 농어촌특별세 분담금은 이 사건 주식을 취득하기 위하여 지급된 비용" -/
  a1 : w.spentToAcquire

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .mergerShare
    spentToAcquire := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2011Du1719
