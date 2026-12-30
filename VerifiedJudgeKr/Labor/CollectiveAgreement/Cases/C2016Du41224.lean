import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-12-27 선고 2016두41224 (공정대표의무위반시정재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-12-27_2016두41224.md` (sha256 `443777b51521e68d…`).
문장 대장: `docs/cba32/ledger/2016두41224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2016Du41224

namespace I1

/-!
## 쟁점 2016두41224-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s13] 원문: "공정대표의무 위반에 해당하고"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교섭창구 단일화 절차에 참여한 다른 노동조합인 원고" -/
  f1 : w.participated = some true
  /-- [s13] 원문: "원고를 배제한 채 피고보조참가인에게만 근로시간 면제를 인정한 것" -/
  f2 : w.treatment = some .timeOff
  /-- [s13] 원문: "원고를 배제한 채 피고보조참가인에게만 근로시간 면제를 인정한 것" -/
  f3 : w.differed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.participated = some true ∧ w.differed = some true := by
  exact ⟨hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .timeOff
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2016Du41224
