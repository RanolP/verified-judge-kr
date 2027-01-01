import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2005-06-09 선고 2004두6426 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-06-09_2004두6426.md` (sha256 `54294f94efb3ff9a…`).
문장 대장: `docs/acq7/ledger/2004두6426.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2004Du6426

namespace I1

/-!
## 쟁점 2004두6426-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s7] 원문: "원심의 이러한 사실인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: vehicle_end_user
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 차량" -/
  f1 : w.subject = .property
  /-- [s7] 원문: "자동차 36대(이하 ‘이 사건 차량’이라 한다)를 10억 33,052,203원에 수입하여" -/
  f2 : w.cause = .vehicleImport
  /-- [s7] 원문: "수입하여 시험용 차량으로 사용하면서" -/
  f3 : w.vehicleUse = some .ownUse
  /-- [s7] 원문: "수입하여 시험용 차량으로 사용하면서" -/
  f4 : w.vehicleDelivered = some true

theorem holding (w : World) (hf : Findings w) : ¬ Excepted w → Liable w := by
  intro he
  refine liable_of_acquired hf.f1 ?_ ?_ he
  · simp only [Acquired, hf.f2]
    exact ⟨hf.f3, hf.f4⟩
  · simp [NonTaxed, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .vehicleImport
    vehicleUse := some .ownUse
    vehicleDelivered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2004Du6426
