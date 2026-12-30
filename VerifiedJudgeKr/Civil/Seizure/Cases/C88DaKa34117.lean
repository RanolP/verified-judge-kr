import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1989-09-12 선고 88다카34117 (전부금)

원문: precedent-kr `민사/대법원/대법원_1989-09-12_88다카34117.md` (sha256 `800326be3f8dc1cd…`).
문장 대장: `docs/seiz246/ledger/88다카34117.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C88DaKa34117

namespace I1

/-!
## 쟁점 88다카34117-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s13] 원문: "원심이 그 전부명령이 무효가 아니라는 취지에서 위와 같이 판실한 것을 부당하다고 할 수 없다"

**미증명** (vocab_gap): 판단된 무효 사유는 실제 채무액보다 많은 액수의 약속어음을 통정허위표시로 공증했다는 것이다(s12, s13). 집행채권이 소멸했거나 처음부터 없었다는 사유(execClaimGone)와 같지 않아 objections로 옮길 수 없다. 전부명령의 날짜, 채무자에 대한 송달, 확정을 말하는 구절도 없어 Settled도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 전부명령이 송달되기 전에 그 인정과 같은 지급금액 또는 상계할 금액이 있다고 인정한 점" -/
  f1 : w.thirdServed = some true
  /-- [s8] 원문: "피고가 삼영사에게 돌려주어야 할 돈은 19,083,923원이 된다고 인정하고" -/
  f2 : w.claim = some .present
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.rectified = none
  /-- [s13] 원문: "그 공정증서에 의한 강제집행인 전부명령" -/
  f4 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ServedThird w ∧ ClaimFit w := by
  exact ⟨Or.inr ⟨by simp [hf.f3], hf.f1⟩, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    thirdServed := some true
    claim := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C88DaKa34117
