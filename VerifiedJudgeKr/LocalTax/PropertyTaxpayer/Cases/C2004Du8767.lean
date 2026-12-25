import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2005-07-28 선고 2004두8767 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-07-28_2004두8767.md` (sha256 `b1e7239459e21a8c…`).
문장 대장: `docs/prop107/ledger/2004두8767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2004Du8767

namespace I1

/-!
## 쟁점 2004두8767-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s9] 원문: "파산자 회사가 재산세 및 그에 따른 도시계획세 및 지방교육세의 각 납세의무자가 된다고 판단한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: trust_registered_only, trust_vests_in_trustee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 재산세의 과세기준일인 2001. 5. 1." -/
  f1 : w.taxDate = 20010501
  /-- [s12] 원문: "수탁자가 신탁의 목적범위를 넘어서서 고유재산으로 이 사건 건물을 취득하였다고 판단한 것은 아니므로" -/
  f2 : w.holding = some .trustee
  /-- [s9] 원문: "신탁등기는 마쳐지지 않았고" -/
  f3 : w.trustRegistered = some false
  /-- [s9] 원문: "파산자 회사 명의의 소유권보존등기가 마쳐져 있을 뿐" -/
  f4 : w.titleRegistered = some true

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide), ActualOwner.trustee hf.f2 (Or.inl hf.f3) (Or.inl hf.f4)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20010501
    holding := some .trustee
    trustRegistered := some false
    titleRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두8767-2 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s16] 원문: "같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: trust_registered_only, trust_vests_in_trustee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 재산세 등의 과세기준일인 2001. 5. 1." -/
  f1 : w.taxDate = 20010501
  /-- [s12] 원문: "수탁자가 신탁의 목적범위를 넘어서서 고유재산으로 이 사건 건물을 취득하였다고 판단한 것은 아니므로" -/
  f2 : w.holding = some .trustee
  /-- [s15] 원문: "이 사건 과세기준일에는 이 사건 건물은 여전히 미등기 상태였던 것" -/
  f3 : w.trustRegistered = some false
  /-- [s12] 원문: "파산자 회사가 건축주명의변경절차를 거치고 직접 건축비용을 부담하여 이 사건 건물을 완공함으로써 이 사건 건물을 원시취득" -/
  f4 : w.builtByHolder = some true

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide), ActualOwner.trustee hf.f2 (Or.inl hf.f3) (Or.inr hf.f4)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20010501
    holding := some .trustee
    trustRegistered := some false
    builtByHolder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyTaxpayer.Cases.C2004Du8767
