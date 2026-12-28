import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1977-05-24 선고 77므7 (인지)

원문: precedent-kr `가사/대법원/대법원_1977-05-24_77므7.md` (sha256 `d64935b3b31c6ad1…`).
문장 대장: `docs/parent847/ledger/77므7.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C77Meu7

namespace I1

/-!
## 쟁점 77므7-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s10] 원문: "청구인 3, 4의 이건 청구의 소가 민법 제864조의 제척기간 도과 후에 제기 된 것이 아님은 동인 등의 연령으로 판단되는 능력의 정도로 보아 분명하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이건 인지청구의 소제기 당시인 1976.1.30" -/
  f1 : w.suit = some .recognition
  /-- [s10] 원문: "민법 제864조의 제척기간" -/
  f2 : w.defendant = some .prosecutor
  /-- [s9] 원문: "소제기 당시인 1976.1.30" -/
  f3 : w.filedFrom = some 19760130 ∧ w.filedBy = some 19760130
  /-- [s10] 원문: "1975.9월에야 청구인들에게 그 사망사실을 알렸다" -/
  f4 : w.knownFrom = some 19750901
  /-- [s7] 원문: "망 청구외 1은 1974.3.30에 사망하였고" -/
  f5 : w.eventOn = some 19740330
  /-- [s9] 원문: "청구인 3, 4는 이건 인지청구의 소제기 당시인 1976.1.30 당시에도 위 신분행위를 할 수 있는 의사능력이 있었다고 볼 수 없다" -/
  f6 : ∀ d, w.capableOn = some d → 19760130 < d

theorem holding (w : World) (hf : Findings w) : Timely w := by
  refine Or.inr (Or.inr ⟨.death, 19750901, 19760130, _, ?_, Or.inl hf.f4, hf.f3.2, rfl, ?_, ?_, ?_⟩)
  · simp [clockOf, hf.f1, hf.f2]
  · decide
  · intro h; cases h
  · intro h; simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    defendant := some .prosecutor
    filedFrom := some 19760130
    filedBy := some 19760130
    knownFrom := some 19750901
    eventOn := some 19740330 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 77므7-2 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s10] 원문: "위 청구인 2인의 청구 역시 사망사실을 안날로부터 1년 내에 이 사건이 제소되었음을 알 수 있음에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이건 인지청구의 소제기 당시인 1976.1.30" -/
  f1 : w.suit = some .recognition
  /-- [s10] 원문: "민법 제864조의 제척기간" -/
  f2 : w.defendant = some .prosecutor
  /-- [s9] 원문: "소제기 당시인 1976.1.30" -/
  f3 : w.filedFrom = some 19760130 ∧ w.filedBy = some 19760130
  /-- [s10] 원문: "1975.9월에야 청구인들에게 그 사망사실을 알렸다" -/
  f4 : w.knownFrom = some 19750901
  /-- [s7] 원문: "망 청구외 1은 1974.3.30에 사망하였고" -/
  f5 : w.eventOn = some 19740330

theorem holding (w : World) (hf : Findings w) : Timely w := by
  refine Or.inr (Or.inr ⟨.death, 19750901, 19760130, _, ?_, Or.inl hf.f4, hf.f3.2, rfl, ?_, ?_, ?_⟩)
  · simp [clockOf, hf.f1, hf.f2]
  · decide
  · intro h; cases h
  · intro h; simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    defendant := some .prosecutor
    filedFrom := some 19760130
    filedBy := some 19760130
    knownFrom := some 19750901
    eventOn := some 19740330 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C77Meu7
