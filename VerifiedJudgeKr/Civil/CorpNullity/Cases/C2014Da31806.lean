import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2016-02-18 선고 2014다31806 (설계용역대금등)

원문: precedent-kr `민사/대법원/대법원_2016-02-18_2014다31806.md` (sha256 `d9a8fe574b60408c…`).
문장 대장: `docs/corpnull429/ledger/2014다31806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2014Da31806

namespace I1

/-!
## 쟁점 2014다31806-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s22] 원문: "공익채권자인 원고의 동의가 없는 이상 그 규정이 원고에게 효력이 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 피고들 각자가 분할되는 회사인지 분할로 설립된 회사인지, 용역대금채권이 분할 전에 성립했는지를 말하는 인정사실이 대법원 판결문에 없다. 회생계획의 책임 제한이 원고에게 미치지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 회생계획은 공익채권자인 원고에 대한 피고들의 연대책임을 면제하고" -/
  f1 : w.route = some .rehabPlan
  /-- [s22] 원문: "공익채권자인 원고의 동의가 없는 이상" -/
  f2 : w.publicConsent = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "공익채권자인 원고" -/
  a1 : w.claimPublic = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Limited w := by
  exact not_limited_of_public w hf.f1 ha.a1 hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .rehabPlan
    publicConsent := some false
    claimPublic := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2014Da31806
