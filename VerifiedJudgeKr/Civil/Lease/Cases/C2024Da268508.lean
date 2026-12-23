import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2025-08-14 선고 2024다268508 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2024다268508.md` (sha256 `212f64909e0535a3…`).
문장 대장: `docs/lease3/ledger/2024다268508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2024Da268508

namespace I1

/-!
## 쟁점 2024다268508-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s30] 원문: "원심은 이와 달리 원고가 주택임대차보호법 제3조 제1항에 의한 대항력을 취득하였다고 판단하고 말았으니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고는 2018. 4. 2. 이 사건 주택에 전입신고를 마치고" -/
  f1 : w.registered = some 20180402
  /-- [s23] 원문: "소외 2는 같은 날 피고에게 이 사건 주택에 관하여 2020. 1. 8. 자 매매를 원인으로 한 소유권이전등기를 마쳐 주었다" -/
  f2 : w.rival = .transferee
  /-- [s23] 원문: "소외 2는 같은 날 피고에게 이 사건 주택에 관하여 2020. 1. 8. 자 매매를 원인으로 한 소유권이전등기를 마쳐 주었다" -/
  f3 : w.rivalDate = some 20200114
  /-- [s16] 원문: "소외 3 소유인 이 사건 주택을 임차하여" -/
  f4 : w.premises = .dwelling
  /-- [s16] 원문: "임대차보증금을 1억 5,000만 원으로 정한 임대차계약을 다시 체결하고" -/
  f5 : w.deposit = some 150000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "당시 이미 원고는 이 사건 주택의 소유자이었으므로, 이러한 점유는 소유권자로서의 점유에 불과할 뿐, 그 주민등록에 의하여 표상되는 점유관계가 임차권을 매개로 하는 점유임을 제3자가 인식할 수 있는 정도라고 보기도 어렵다" -/
  a1 : ∀ d : Nat, d < 20200114 → ¬ w.regPublic d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨20200114, by simp [refDate, hf.f2, hf.f3], ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 20180402
    rivalDate := some 20200114
    deposit := some 150000000
    regPublic := fun d => 20200114 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2024Da268508
