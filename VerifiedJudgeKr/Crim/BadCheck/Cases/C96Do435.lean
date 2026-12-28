import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1996-04-26 선고 96도435 (부정수표단속법위반·위조유가증권행사·사기·무고)

원문: precedent-kr `형사/대법원/대법원_1996-04-26_96도435.md` (sha256 `f19837fb6e9134d0…`).
문장 대장: `docs/badcheck2/ledger/96도435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C96Do435

namespace I1

/-!
## 쟁점 96도435-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s21] 원문: "피고인은 위 수표가 지급되지 아니한 데에 대하여 책임을 면할 수 없다 할 것이다"

**미증명** (no_facts): 발행과 유통 제공은 인정되었으나 판례내용에 제시기간 안의 제시, 지급거절 사유, 발행 당시의 예견을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s21] 원문: "수표가 피고인의 의사에 의하여 발행되어" -/
  f2 : ∃ r, w.role = some r ∧ r ≠ .outsider
  /-- [s21] 원문: "발행되어 거래의 유통에 제공된 이상" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨Or.inl hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ⟨.issuer, ?_, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C96Do435
