import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-06-14 선고 82도2103 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1983-06-14_82도2103.md` (sha256 `bb332f6bb6226658…`).
문장 대장: `docs/badcheck2/ledger/82도2103.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C82Do2103

namespace I1

/-!
## 쟁점 82도2103-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s20] 원문: "이건 수표의 사용을 묵시적으로 승인한 것이라고 단정하기 어렵고"

이 판결이 스스로 세운 법리로 증명함: impersonated_not_drawer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "부정수표단속법 제2조 제2항 위반으로 기소된" -/
  f1 : w.charge = .dishonor
  /-- [s18] 원문: "피고인 모르게 위 16매의 수표중 이 사건 7매의 수표에 액면금액을 기재하고 보관중이던 위 대표이사 직인을 날인하여 피고인 명의의 이 사건 7매의 수표를 발행한 사실" -/
  f2 : w.role = some .impersonated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "위 정영식 등은 피고인 모르게" -/
  a1 : ¬ w.conspired

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  exact not_offense_of_not_drawer w hf.f1 (by simp [Drawer, hf.f2, ha.a1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .impersonated }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C82Do2103
