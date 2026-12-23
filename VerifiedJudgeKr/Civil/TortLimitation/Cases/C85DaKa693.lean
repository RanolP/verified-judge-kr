import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1988-10-11 선고 85다카693 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1988-10-11_85다카693.md` (sha256 `94f00ac532f26c40…`).
문장 대장: `docs/tort766/ledger/85다카693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C85DaKa693

namespace I3

/-!
## 쟁점 85다카693-3 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s27] 원문: "피고 시효항변을 배척한 원심의 조치는 정당하므로"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. s23의 '솟장송달 익일인 1981.3.29.'에서 제소일을 거꾸로 셈하는 것은 추측이고, 1981.11.6.에 확정된 부분의 청구는 그 뒤에 더해졌을 것이어서 한 날짜로 옮길 수도 없다. 안 날(knewOn)에 관한 판단도 없다. 그래서 ¬ Lapsed w도 ¬ LongLapsed w도 끌어낼 수 없다. 기산일이 1980.10.27. 이후라는 판단과 채무자가 국가라는 사실에서, 1985.10.27.까지는 장기 기간(5년)이 지나지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국가인 피고승소로 확정된" -/
  f1 : w.debtor = .state
  /-- [s29] 원문: "이사건 불법행위로 인하여 원고가 입은 손해" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "말소등기청구 소송이 피고승소로 확정된 1980.10.27. 및 1981.11.6.에 시효가 진행된다고 보아" -/
  a1 : ∀ t, w.tortOn t → 19801027 ≤ t

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 19851027 → ¬ LongRunOut w c := by
  intro c hc ⟨_, t, ht, hlt⟩
  rw [longYears_of_public_debtor w (by rw [hf.f1]; decide)] at hlt
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (Nat.le_trans hc (Nat.add_le_add_right (ha.a1 t ht) 50000)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    tortOn := fun d => d = 19801027 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C85DaKa693
