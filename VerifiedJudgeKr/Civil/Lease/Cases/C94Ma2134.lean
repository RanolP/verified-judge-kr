import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1995-06-05 선고 94마2134 (낙찰허가결정)

원문: precedent-kr `민사/대법원/대법원_1995-06-05_94마2134.md` (sha256 `ac7eda45fcad19d2…`).
문장 대장: `docs/lease3/ledger/94마2134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C94Ma2134

namespace I2

/-!
## 쟁점 94마2134-2 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s14] 원문: "재항고인 4가 이해관계인이 아니라는 원심의 판단은 그 이유시에 잘못이 있다고 하더라도 결과적으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: interested_tenant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 건물로 주민등록을 이전한 바가 없으므로" -/
  f1 : w.registered = none
  /-- [s14] 원문: "재항고인 4는 재항고인 5로부터 이 사건 건물의 일부를 전차하여 인도를 받았으나" -/
  f2 : ∃ x : Nat, w.delivered = some x

theorem holding (w : World) (hf : Findings w) : ¬ InterestedTenant w := by
  exact fun h => not_perfected_of_no_registration w hf.f1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94마2134-3 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s16] 원문: "재항고인 5는 주택의 인도와 주민등록을 마친 주택임차인으로서 민사소송법 제607조 제4호 소정의 이해관계인에 해당함"

이 판결이 스스로 세운 법리로 증명함: interested_tenant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "재항고인 5가 1991. 6. 30. 소유자인 소외인으로부터 이 사건 건물을 임차하고" -/
  f1 : w.leased = true
  /-- [s15] 원문: "소유자인 소외인으로부터 이 사건 건물을 임차하고" -/
  f2 : w.lessor = .owner
  /-- [s15] 원문: "이 사건 건물을 임차하고 이를 인도받은 사실은 원심이 적법하게 확정한 바이고" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s15] 원문: "재항고인 5는 자신의 처와 가족들의 주민등록을 1991.6.8. 이 사건 건물로 이전하였을 뿐만 아니라" -/
  f4 : w.registered = some 19910608
  /-- [s16] 원문: "주민등록을 마친 주택임차인으로서" -/
  f5 : w.premises = .dwelling

theorem holding (w : World) (hf : Findings w) : InterestedTenant w := by
  obtain ⟨x, hx⟩ := hf.f3
  exact ⟨⟨hf.f1, Or.inl hf.f5⟩, max x 19910608, x, 19910608, hx, hf.f4, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 19910630
    registered := some 19910608 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Lease.Cases.C94Ma2134
