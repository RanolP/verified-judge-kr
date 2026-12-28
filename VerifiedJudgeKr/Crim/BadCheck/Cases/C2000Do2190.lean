import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2000-09-05 선고 2000도2190 (부정수표단속법위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2000-09-05_2000도2190.md` (sha256 `125126975a76ad75…`).
문장 대장: `docs/badcheck2/ledger/2000도2190.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2000Do2190

namespace I1

/-!
## 쟁점 2000도2190-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s7] 원문: "피고인에 대하여 위 수표가 지급되지 아니한 데에 따른 부정수표단속법 제2조 제2항 위반의 책임을 물을 수 없다고 판단한 것은 옳고"

**미증명** (other): 순환: 다툰 점이 보충·지급제시를 예견할 수 있었는지인데, 불성립의 근거가 "예견할 수 없었고 … 잘못이 있다고 할 수 없으므로"라는 그 평가뿐이다. 사실에서 예견을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부정수표단속법 제2조 제2항 위반의 책임" -/
  f1 : w.charge = .dishonor
  /-- [s7] 원문: "그 판시의 수표를 발행·교부한 경위" -/
  f2 : w.act = some .delivered
  /-- [s7] 원문: "액면과 발행일이 백지로 된 그 판시의 수표" -/
  f3 : w.amountBlank = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    amountBlank := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2000Do2190
