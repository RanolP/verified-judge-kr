import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-05-28 선고 84누545 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-05-28_84누545.md` (sha256 `82b8643f502e969a…`).
문장 대장: `docs/pit88/ledger/84누545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu545

namespace I1

/-!
## 쟁점 84누545-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s26] 원문: "원고의 이 사건 대지 출자행위를 자산의 양도로 보지 아니하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 소유인 위 대지" -/
  f1 : w.asset = some .realEstate
  /-- [s8] 원문: "연립주택을 신축, 분양하기로 하는 내용의 동업계약을 맺고 원고는 그 소유인 위 대지를 돈 28,500,000원으로 평가하여 이를 현물출자하고" -/
  f2 : w.form = some .partnershipContribution

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .partnershipContribution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu545
