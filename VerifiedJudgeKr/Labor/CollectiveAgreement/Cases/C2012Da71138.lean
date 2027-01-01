import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2015-10-29 선고 2012다71138 (임금)

원문: precedent-kr `민사/대법원/대법원_2015-10-29_2012다71138.md` (sha256 `4c1f7d8cf6bb4ef6…`).
문장 대장: `docs/cba32/ledger/2012다71138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Da71138

namespace I1

/-!
## 쟁점 2012다71138-1 — 보정용

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s15] 원문: "그 전까지는 이 사건 단체협약이 적용되고, 또한 그 실효 전인 2009. 3. 31. 이 사건 지회에 가입한 일부 선정자들에게도 이 사건 단체협약이 적용된다"

이 판결이 스스로 세운 법리로 증명함: ext_not_2y
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2006. 3. 31. 그 유효기간이 만료되고" -/
  f1 : w.agreedEnd = some 20060331
  /-- [s15] 원문: "협약의 유효기간이 만료되어도 갱신협약이 체결될 때까지는 본 협약의 효력은 지속한다" -/
  f2 : w.ext = some .openEnded
  /-- [s15] 원문: "이후 새로운 단체협약이 체결되지 아니하였는데" -/
  f3 : w.newAgreement = some false
  /-- [s15] 원문: "피고가 2010. 2. 1. 이 사건 단체협약의 해지를 통보한 사실" -/
  f4 : w.noticeOn = some 20100201
  /-- [s15] 원문: "2009. 3. 31. 이 사건 지회에 가입한 일부 선정자들" -/
  f5 : w.atDate = some 20090331

theorem holding (w : World) (hf : Findings w) : InForceTillNotice w ∧ InForce w := by
  have hk : ∀ t, 20060331 < t → t < 20100801 → InForce (w.at' t) := by
    intro t h1 h2
    refine ⟨hf.f3, Or.inr ⟨t, rfl, Or.inl ⟨20060331, hf.f1, h1⟩, Or.inr (Or.inl ⟨hf.f2, Or.inr ⟨20100201, 6, hf.f4, by decide, ?_⟩⟩)⟩⟩
    have he : addMonths 20100201 6 = 20100801 := by decide
    rw [he]; exact h2
  refine ⟨⟨20060331, 20100201, 6, hf.f1, hf.f4, by decide, by decide, ?_⟩, ?_⟩
  · intro t h1 h2
    have he : addMonths 20100201 6 = 20100801 := by decide
    rw [he] at h2
    exact hk t h1 h2
  · have h := hk 20090331 (by decide) (by decide)
    have e : w.at' 20090331 = w := by
      have hd := hf.f5
      cases w; simp only [World.at'] at *; simp_all
    rwa [e] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20060331
    ext := some .openEnded
    newAgreement := some false
    noticeOn := some 20100201
    atDate := some 20090331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다71138-2 — 보정용

법원의 결론: 문제 된 날에 단체협약이 실효되어 있다
[s15] 원문: "6개월이 경과한 2010. 8. 1. 실효되었다고 봄이 타당하므로"

이 판결이 스스로 세운 법리로 증명함: ext_not_2y
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2006. 3. 31. 그 유효기간이 만료되고" -/
  f1 : w.agreedEnd = some 20060331
  /-- [s15] 원문: "협약의 유효기간이 만료되어도 갱신협약이 체결될 때까지는 본 협약의 효력은 지속한다" -/
  f2 : w.ext = some .openEnded
  /-- [s15] 원문: "이후 새로운 단체협약이 체결되지 아니하였는데" -/
  f3 : w.newAgreement = some false
  /-- [s15] 원문: "피고가 2010. 2. 1. 이 사건 단체협약의 해지를 통보한 사실" -/
  f4 : w.noticeOn = some 20100201
  /-- [s15] 원문: "2010. 8. 1. 실효되었다고" -/
  f5 : w.atDate = some 20100801

theorem holding (w : World) (hf : Findings w) : LapsedSince w := by
  refine ⟨_, hf.f5, fun t h => ⟨t, rfl, Or.inl ⟨_, hf.f1, Nat.lt_of_lt_of_le (by decide) h⟩, Or.inr (Or.inl ⟨hf.f2, Or.inl ⟨_, 6, hf.f4, by decide, Or.inl ⟨by decide, ?_⟩⟩⟩)⟩⟩
  have he : addMonths 20100201 6 = 20100801 := by decide
  rw [he]; exact h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20060331
    ext := some .openEnded
    newAgreement := some false
    noticeOn := some 20100201
    atDate := some 20100801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2012Da71138
