import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2000-02-22 선고 99도3716 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2000-02-22_99도3716.md` (sha256 `70c98fb2eb1397ef…`).
문장 대장: `docs/traffic3/ledger/99도3716.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C99Do3716

namespace I1

/-!
## 쟁점 99도3716-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s8] 원문: "이러한 사고는 위 특례법 제3조 제2항 단서 제10호 소정의 의무를 위반함으로써 일어난 사고에 해당하지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: passenger_duty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피해자를 추락케 하여 요치 16주의 상해를 입게 한 사실" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "피고인은 15t 화물차의 운전자로서" -/
  f2 : w.accusedDrove = true
  /-- [s8] 원문: "미처 차에서 내린 것을 확인하지 않은 채 출발함으로써 피해자를 추락케 하여" -/
  f3 : w.whileDriving = true
  /-- [s8] 원문: "적재함에서 철근 적재 작업하던 피해자 공소외인" -/
  f4 : w.victimRole = .cargoWorker
  /-- [s8] 원문: "위 특례법 제3조 제2항 단서 제10호 소정의 의무를 위반함으로써 일어난 사고에 해당하지 않는다" -/
  f5 : w.raised = some [.clause .passenger]

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨[.clause .passenger], hf.f5, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  have h : w.victimRole = .passenger := hm.2.1.2.1
  simp [hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .passenger]
    victimRole := .cargoWorker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C99Do3716
