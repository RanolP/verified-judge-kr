import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2015-02-26 선고 2014두44076 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-02-26_2014두44076.md` (sha256 `6b1345b8d4c18a75…`).
문장 대장: `docs/pit88/ledger/2014두44076.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2014Du44076

namespace I1

/-!
## 쟁점 2014두44076-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 및 구 건물" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "매도하기로 하는 매매계약" -/
  f2 : w.form = some .sale
  /-- [s10] 원문: "합의해제되었고, 이를 가장행위라고 볼 수도 없다" -/
  f3 : w.undo = .disputedRescission

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이를 가장행위라고 볼 수도 없다" -/
  a1 : ¬ w.shamRescission

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Transfer w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, hf.f3, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    undo := .disputedRescission }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2014Du44076
