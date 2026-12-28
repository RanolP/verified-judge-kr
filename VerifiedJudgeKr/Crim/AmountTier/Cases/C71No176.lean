import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 광주고등법원 1973-03-07 선고 71노176 (특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/광주고등법원_1973-03-07_71노176.md` (sha256 `0da45c765f7809da…`).
문장 대장: `docs/agg3/ledger/71노176.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C71No176

namespace I1

/-!
## 쟁점 71노176-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s11] 원문: "그 이하의 경우로서 형법 제129조 제1항소정의 수뢰죄의 경합범이라 할 것임에도"

**미증명** (no_facts): 순환: 직권판단의 대상이 바로 공여자가 다른 여러 수뢰를 합할지(경합범인지)인데, 법원은 '경합범이라 할 것'이라는 결론만 적고 범의가 단일하지 않다거나 방법이 다르다는 구절을 두지 않았다. 공여자가 여럿임은 사실로 적었으나, 이것만으로 Separate가 서는 갈래가 규칙에 없다. 그 밖에도 공여자가 외국인이 아니라는 구절(1990. 12. 31. 전 제2조 제2항)이 없고, 정확한 행위일과 원심 선고일이 없어 적용할 시행본도 규칙으로 정해지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특정범죄가중처벌등에관한법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s14] 원문: "형법 제129조 제1항에 해당하므로" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "도정업자 공소외 3으로부터 금 20만 원, 공소외 4으로부터 23만 원, 공소외 5로부터 금 26만 원, 공소외 6으로부터 금 10만 원, 공소외 1로부터 금 4만 원, 공소외 7로부터 금 8만 원을 수뢰" -/
  f3 : w.acts = [⟨.cash 200000, .self, none, none, none⟩, ⟨.cash 230000, .self, none, none, none⟩, ⟨.cash 260000, .self, none, none, none⟩, ⟨.cash 100000, .self, none, none, none⟩, ⟨.cash 40000, .self, none, none, none⟩, ⟨.cash 80000, .self, none, none, none⟩]
  /-- [s14] 원문: "용액금 910,000원을 수수하여 소비한 것" -/
  f4 : w.exhaustive = true
  /-- [s11] 원문: "수 10여회에 걸쳐서" -/
  f5 : w.multi = some true
  /-- [s11] 원문: "1970.3.경까지" -/
  f6 : w.endedNotBefore = some 19700301
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.endedOn = none
  /-- [s11] 원문: "1969.10.경부터" -/
  f8 : w.startedNotBefore = some 19691001
  /-- [s11] 원문: "공소외 3으로부터 금 20만 원, 공소외 4으로부터 23만 원" -/
  f9 : w.giversDiffer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∀ a ∈ w.acts, a.gain.value < 500000) ∧ sumActs w.acts = 910000 ∧ (w.victimsDiffer ≠ some false → ¬ w.sharedInterest → ¬ OneCrime w) := by
  refine ⟨by rw [hf.f3]; simp [Gain.value], by rw [hf.f3]; simp [sumActs, Gain.value], fun hV hS => by
    rintro (⟨h1, _⟩ | ⟨_, h2 | ⟨_, _, ⟨_, h5⟩ | h5 | h5⟩⟩)
    · rw [hf.f5] at h1; cases h1
    · rw [hf.f2] at h2; cases h2
    · exact h5 hf.f9
    · exact hV h5
    · exact hS h5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 200000, .self, none, none, none⟩, ⟨.cash 230000, .self, none, none, none⟩, ⟨.cash 260000, .self, none, none, none⟩, ⟨.cash 100000, .self, none, none, none⟩, ⟨.cash 40000, .self, none, none, none⟩, ⟨.cash 80000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    startedNotBefore := some 19691001
    endedNotBefore := some 19700301
    giversDiffer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C71No176
