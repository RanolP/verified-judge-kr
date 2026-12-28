import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2015-01-29 선고 2014다49425 (원인무효에인한소유권말소등기)

원문: precedent-kr `민사/대법원/대법원_2015-01-29_2014다49425.md` (sha256 `7df3263a2dc1cae1…`).
문장 대장: `docs/coown265/ledger/2014다49425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2014Da49425

namespace I1

/-!
## 쟁점 2014다49425-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정된다
[s17] 원문: "대습상속인들의 상속분에 관하여는 원고가 공유물의 보존행위로 그 말소를 청구할 수 있다고 할 것이나"

**미증명** (rule_gap): 목표 SoloExceptShare는 등기명의인의 지분을 뺀 나머지 전부에 관하여 말소를 구할 수 있다는 말인데, 법원은 대습상속인들의 상속분에 관해서만 그렇게 판단하고 소외 2 등의 상속분은 결론을 내지 않았다(s17, s18). 옮긴 전제로 SoloExceptShare가 나오기는 하지만 법원의 결론보다 넓다. 규칙에는 어느 공유자의 지분에 관한 청구인지와, 다른 공유자의 이해와 충돌하면 보존행위가 되지 못한다는 법리(s14)가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "망 소외 1의 공동상속인인 사실" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "망 소외 1의 공동상속인인 사실" -/
  f2 : w.party = some .coOwner
  /-- [s17] 원문: "각 상속분에 해당하는 부분까지 말소를 구하는 것" -/
  f3 : w.solo = some .cancelVoidReg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 증여계약이 무효라고 판단한 것은 정당하고" -/
  a1 : w.regVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    solo := some .cancelVoidReg
    regVoid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다49425-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "공유물의 보존행위에 해당하는지 여부를 심리하였어야 할 것이다"

**미증명** (court_undetermined): 소외 2 등의 진의를 심리하지 않았다고 하여 그 상속분 부분을 파기환송했다(s18, s19). 다른 공유자의 이해와 충돌하면 보존행위가 되지 못한다는 법리(s14)는 규칙에 없어서, 옮긴 전제에 규칙을 적용하면 이 부분도 말소를 구할 수 있다는 결론(SoloExceptShare)이 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "망 소외 1의 공동상속인인 사실" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "망 소외 1의 공동상속인인 사실" -/
  f2 : w.party = some .coOwner
  /-- [s17] 원문: "각 상속분에 해당하는 부분까지 말소를 구하는 것" -/
  f3 : w.solo = some .cancelVoidReg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 증여계약이 무효라고 판단한 것은 정당하고" -/
  a1 : w.regVoid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner
    solo := some .cancelVoidReg
    regVoid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2014Da49425
