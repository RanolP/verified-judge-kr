import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1985-07-09 선고 84도1405 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1985-07-09_84도1405.md` (sha256 `df247fc0f7d9d290…`).
문장 대장: `docs/badcheck2/ledger/84도1405.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C84Do1405

namespace I1

/-!
## 쟁점 84도1405-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "제2조 제2항 소정의 구성요건을 충족한 수표라고 할 수는 없을 것인즉"

**미증명** (rule_gap): 법원은 발행인이 정정인 날인을 거부해 정정인이 없으면 발행일이 적법하게 정정되지 않았고 정정된 수표의 요건도 흠결되었다고 보았다(s10). 규칙의 PresentedInTime은 제시 당시 적힌 발행일(faceDate)만 보고, 그 정정이 적법한지를 묻지 않는다. 제시일도 판례내용에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부정수표단속법 제2조 제2항 소정의 구성요건" -/
  f1 : w.charge = .dishonor
  /-- [s10] 원문: "그 수표의 발행인인 피고인" -/
  f2 : w.role = some .issuer
  /-- [s9] 원문: "피고인이 조흥은행 대구지점의 대출금에 대한 견질담보용으로 발행한 수표" -/
  f3 : w.act = some .delivered
  /-- [s10] 원문: "위 은행대리 심재택이 발행일자를 1983.4.30로 정정하였으나" -/
  f4 : w.faceDate = some (.on 19830430)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨Or.inl ⟨.issuer, hf.f2, by decide⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    faceDate := some (.on 19830430) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C84Do1405
