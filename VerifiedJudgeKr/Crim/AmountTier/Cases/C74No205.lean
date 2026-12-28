import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1977-07-21 선고 74노205 (특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1977-07-21_74노205.md` (sha256 `839762895f8b18a4…`).
문장 대장: `docs/agg3/ledger/74노205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C74No205

namespace I1

/-!
## 쟁점 74노205-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s13] 원문: "피고인들의 원판시 소위는 위 법조에 해당되지 않는 것이라고 아니할 수 없다"

**미증명** (no_facts): 순환: 직권판단의 대상이 여러 차례의 수뢰를 하나의 죄로 볼지인데, 법원은 범행시기와 공여자가 다르다는 것만 들고 범의가 단일하지 않다거나 방법이 다르다고 하지 않았다('범행동기나 범행방법이 동일하다 하여도'). 공여자가 여럿임은 사실로 적었으나, 이것만으로 Separate가 서는 갈래가 규칙에 없다. 합계 1,400,000원과 1인당 1,000원 내지 20,000원은 공소사실일 뿐 이 법원이 인정한 사실이 아니다. 공여자가 외국인이 아니라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "이를 통털어 하나의 뇌물죄로 보기는 어렵다" -/
  f2 : w.base = some .bribery
  /-- [s13] 원문: "그 범행시기가 모두 다르고 뇌물공여자도 또한 다르므로" -/
  f3 : w.multi = some true
  /-- [s13] 원문: "뇌물공여자도 또한 다르므로" -/
  f4 : w.giversDiffer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.victimsDiffer ≠ some false → ¬ w.sharedInterest → ¬ OneCrime w := by
  intro hV hS
  exact by
    rintro (⟨h1, _⟩ | ⟨_, h2 | ⟨_, _, ⟨_, h5⟩ | h5 | h5⟩⟩)
    · rw [hf.f3] at h1; cases h1
    · rw [hf.f2] at h2; cases h2
    · exact h5 hf.f4
    · exact hV h5
    · exact hS h5

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some true
    giversDiffer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 74노205-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s13] 원문: "피고인들의 원판시 소위는 위 법조에 해당되지 않는 것이라고 아니할 수 없다"

**미증명** (no_facts): 공여자가 외국인이 아니라는 구절이 없다(1990. 12. 31. 전 특정범죄가중법 제2조 제2항, DomesticOk). '관내업자들'이라고만 했다. 액수 쪽 요건은 모두 합해도 73,000원이어서 죄수와 관계없이 선다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s34] 원문: "형법 제129조" -/
  f2 : w.base = some .bribery
  /-- [s22] 원문: "공소외 1로부터 금 13,000원" -/
  f3 : w.acts[0]? = some ⟨.cash 13000, .self, none, none, none⟩
  /-- [s23] 원문: "공소외 2로부터 합계 금 30,000원" -/
  f4 : w.acts[1]? = some ⟨.cash 30000, .self, none, none, none⟩
  /-- [s24] 원문: "공소외 3으로부터 금 30,000원" -/
  f5 : w.acts[2]? = some ⟨.cash 30000, .self, none, none, none⟩
  /-- [s24] 원문: "각 교부받아 직무에 관하여 뇌물을 수수한 것이다" -/
  f6 : w.acts.length = 3
  /-- [s24] 원문: "각 교부받아 직무에 관하여 뇌물을 수수한 것이다" -/
  f7 : w.exhaustive = true
  /-- [s23] 원문: "같은달 26." -/
  f8 : w.endedOn = some 19701026
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.citedOldBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DomesticOk w → Excluded w := by
  intro hd
  have hacts : w.acts = [⟨.cash 13000, .self, none, none, none⟩, ⟨.cash 30000, .self, none, none, none⟩, ⟨.cash 30000, .self, none, none, none⟩] := by
    have aux : ∀ l : List Act, ∀ x y z : Act, l[0]? = some x → l[1]? = some y → l[2]? = some z → l.length = 3 → l = [x, y, z] := by
      intro l x y z h0 h1 h2 h3
      match l, h3 with
      | [a, b, c], _ => simp at h0 h1 h2; simp [h0, h1, h2]
    exact aux _ _ _ _ hf.f3 hf.f4 hf.f5 hf.f6
  refine ⟨hd, Or.inr (Or.inr (Or.inr (Or.inl ⟨by rw [hf.f1]; decide, hf.f7, by rw [hacts]; decide, ?_⟩)))⟩
  have hs : sumActs (countedActs w) = 73000 := by simp [countedActs, hacts, sumActs, Gain.value]
  simp only [hs, Applies, hf.f1, hf.f8, hf.f9, hf.f10]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 13000, .self, none, none, none⟩, ⟨.cash 30000, .self, none, none, none⟩, ⟨.cash 30000, .self, none, none, none⟩]
    exhaustive := true
    endedOn := some 19701026 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C74No205
