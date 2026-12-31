import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-04-12 선고 2000다70460 (임대차보증금반환)

원문: precedent-kr `민사/대법원/대법원_2002-04-12_2000다70460.md` (sha256 `cd9a69ba4e7d8256…`).
문장 대장: `docs/lease3/ledger/2000다70460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da70460

namespace I1

/-!
## 쟁점 2000다70460-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "피고는 주택임대차보호법 제3조 제2항에 의하여 원고와 주식회사 대승 사이의 임대차계약상 임대인의 지위를 승계하였다고 보아야 할 것이고"

이 판결이 스스로 세운 법리로 증명함: transferee_final, trustee_full_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 주식회사 대승으로부터, 위 회사가 신축한 임대아파트 중 1세대를 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "위 회사가 신축한 임대아파트 중 1세대를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "임차주택의 인도와 전입신고를 마침으로써" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s9] 원문: "임차주택의 인도와 전입신고를 마침으로써" -/
  f4 : ∃ y : Nat, w.registered = some y
  /-- [s9] 원문: "위 아파트를 신탁법에 따라 신탁하여 신탁을 원인으로 한 소유권이전등기를 마쳤는데" -/
  f5 : w.acquired = some .trust

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "임차주택의 인도와 전입신고를 마침으로써 주택임대차보호법 제3조 제1항 소정의 대항요건을 갖춘 후" -/
  a1 : ∃ r : Nat, w.rivalDate = some r ∧ EffectiveBefore w r

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LessorSucceeds w := by
  obtain ⟨r, hr, he⟩ := ha.a1
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨.trust, hf.f5, by decide⟩, r, by simp [hf.f5, hr], he⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19950101
    registered := some 19950101
    acquired := some .trust
    rivalDate := some 19950601 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, rfl⟩, ⟨_, rfl⟩, rfl⟩, ⟨19950601, rfl, 19950101, by decide, 19950101, 19950101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da70460
