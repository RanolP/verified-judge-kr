import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-02-24 선고 2007두21587 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-24_2007두21587.md` (sha256 `ea8965a6d5073772…`).
문장 대장: `docs/cit41/ledger/2007두21587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2007Du21587

namespace I2

/-!
## 쟁점 2007두21587-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s20] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 법원은 그 인건비가 구 시행규칙 제27조 제1항 제2호 [별표 4]의 무형고정자산에 해당하지 않는다고 보았다. 별표의 무형고정자산 목록을 옮긴 규칙이 없고 원문도 대조하지 못했다. 사업권을 나중에 취득하지 못한 사실만으로 1995 사업연도의 자산 계상을 부정하는 규칙은 사후 사정에 기대므로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 위성방송사업권을 취득하지 못한" -/
  f1 : w.method = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2007Du21587
