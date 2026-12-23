import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2016-10-27 선고 2016두43725 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두43725.md` (sha256 `9693a91d57a1c90c…`).
문장 대장: `docs/farm69/ledger/2016두43725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2016Du43725

namespace I1

/-!
## 쟁점 2016두43725-1 — 검증용(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s10] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 적용 조문이 구 조세특례제한법 제68조 제2항(농업회사법인에 대한 농지 현물출자 면제)과 시행령 제63조 제4항이다. Rules.lean의 Basis에 이 조문이 없고 Requisite도 제69조(자경농지 감면)의 요건만 담고 있어 ¬ Requisite w로 옮길 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들이 실질적으로 그들 소유의 이 사건 농지에서 노동력의 2분의 1 이상으로써 농작물을 경작하거나 다년생식물을 재배하였다고 볼 수 없으므로" -/
  a1 : ¬ w.halfOwnLabor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C2016Du43725
