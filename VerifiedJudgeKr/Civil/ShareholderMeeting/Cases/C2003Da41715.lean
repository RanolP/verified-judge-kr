import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-12-10 선고 2003다41715 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2004-12-10_2003다41715.md` (sha256 `d8f7dc1b3060b07a…`).
문장 대장: `docs/shmeet376/ledger/2003다41715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2003Da41715

namespace I1

/-!
## 쟁점 2003다41715-1 — 보정용

법원의 결론: 소수주주의 총회 소집청구가 적법하다(허가)
[s11] 원문: "상법 제366조에 기하여 주주총회의 소집을 청구할 수 있고"

이 판결이 스스로 세운 법리로 증명함: code_route_kept
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 주주총회의 소집을 청구할 당시 상법 소정의 주식보유비율인 3% 이상(18.72%)의 피고 회사 발행주식을 보유하고 있던 그래닛창업투자 주식회사" -/
  f1 : ∃ h t, w.holding = some h ∧ w.total = some t ∧ 0 < h ∧ 1871 * t ≤ 10000 * h
  /-- [s11] 원문: "6월의 보유기간요건을 갖추지 못하여" -/
  f2 : w.heldSixMonths = some false

theorem holding (w : World) (hf : Findings w) : EitherRoute w ∧ ¬ SecuritiesRoute w := by
  obtain ⟨h, t, hh, ht, h0, hr⟩ := hf.f1
  refine ⟨Or.inl ⟨h, t, hh, ht, h0, Or.inl (by omega)⟩, fun hs => ?_⟩
  have := hs.2
  rw [hf.f2] at this
  cases this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holding := some 1872
    total := some 10000
    heldSixMonths := some false }

theorem consistent : Findings model := by
  exact ⟨⟨1872, 10000, rfl, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다41715-2 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s11] 원문: "이 사건 주주총회에 적법한 소집권이 없는 자에 의하여 소집된 절차상의 흠이 있다고 볼 수 없다"

**미증명** (no_facts): 소집권자의 흠이 없다는 것만 판단했다. 총회 개최, 통지 범위, 정족수 등 다른 하자가 없다는 구절이 없어 허용된 목표(¬ NonexistGround, ¬ CancelGround)에 이르지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "법원의 허가를 얻어 이 사건 주주총회를 소집한" -/
  f1 : w.convenor = some .courtPermitted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.convenor = some .noAuthority) := by
  simp [hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convenor := some .courtPermitted }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2003Da41715
