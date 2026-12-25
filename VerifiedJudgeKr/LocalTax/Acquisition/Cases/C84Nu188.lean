import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1984-08-21 선고 84누188 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-08-21_84누188.md` (sha256 `b489d772fdd972ed…`).
문장 대장: `docs/acq7/ledger/84누188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C84Nu188

namespace I1

/-!
## 쟁점 84누188-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s10] 원문: "원고가 위 시설물의 소유권을 취득한 바 없다"

**미증명** (other): 다툼은 준공 즉시 기부채납하기로 한 시설을 원고가 원시취득하는지이다. 직접 귀속된다는 판단 하나가 곧 결론이라 vestsInState를 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 지하상가를 준공한 사실" -/
  f1 : w.subject = .newBuilding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C84Nu188
