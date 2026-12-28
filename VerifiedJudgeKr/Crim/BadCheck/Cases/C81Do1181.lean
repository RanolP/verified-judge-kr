import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-09-22 선고 81도1181 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1981-09-22_81도1181.md` (sha256 `f027b742e5b9bedf…`).
문장 대장: `docs/badcheck2/ledger/81도1181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C81Do1181

namespace I1

/-!
## 쟁점 81도1181-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s9] 원문: "부정수표 발행의 죄책을 면하거나 그 고의가 없다고 할 수 없을 것이므로"

**미증명** (no_facts): 순환: 고의가 쟁점이고, 예견했다는 말은 이 쟁점에 대한 법원의 결론이다. 제시기간 안의 제시와 지급거절 사유를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "부정수표단속법 제2조 제2항 위반의 범죄" -/
  f1 : w.charge = .dishonor
  /-- [s8] 원문: "피고인이 이 사건 수표를 발행할 때에" -/
  f2 : w.role = some .issuer
  /-- [s8] 원문: "이 사건 수표를 발행할 때에" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C81Do1181
