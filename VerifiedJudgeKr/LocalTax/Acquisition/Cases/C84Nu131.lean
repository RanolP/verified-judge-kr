import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1984-12-11 선고 84누131 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누131.md` (sha256 `2f1f369fab52540c…`).
문장 대장: `docs/acq7/ledger/84누131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C84Nu131

namespace I1

/-!
## 쟁점 84누131-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s16] 원문: "원고가 이 사건 안양역전 지하도 겸 상가시설물의 원시취득자인 것을 전제로 한 피고의 취득세부과처분은 위법하다"

**미증명** (rule_gap): 다툼은 점포를 포함한 시설이 도시계획법 제83조 제2항의 공공시설로서 시에 직접 귀속되는지이다. 그 귀속 조문이 규칙에 없어 vestsInState를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "도시계획사업의 시행으로 설치한" -/
  f1 : w.subject = .newBuilding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C84Nu131
