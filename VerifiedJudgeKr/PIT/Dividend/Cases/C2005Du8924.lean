import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2007-10-25 선고 2005두8924 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-25_2005두8924.md` (sha256 `5adbad762bf2566a…`).
문장 대장: `docs/pit17/ledger/2005두8924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2005Du8924

namespace I2

/-!
## 쟁점 2005두8924-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s16] 원문: "이 사건 원천징수처분이 적법하다고 판단한 것은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: treasury_restricted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "다른 주주들에게만 배정함으로 인하여" -/
  f1 : w.holder = true
  /-- [s16] 원문: "주식발행초과금의 50%를 자본전입" -/
  f2 : w.event = some .capitalization
  /-- [s16] 원문: "자기주식에 대하여는 자기주식취득의 제한으로 배정하지 못함" -/
  f3 : w.treasuryHeld = true
  /-- [s16] 원문: "주식발행초과금의 50%를 자본전입" -/
  f4 : w.source = some .capitalReserve
  /-- [s16] 원문: "그 소유주식 비율을 초과하여 배정받은 무상주" -/
  f5 : w.overProRata = true
  /-- [s16] 원문: "2000. 5. 26." -/
  f6 : w.date = some 20000526

theorem holding (w : World) (hf : Findings w) : DeemedDividend w := by
  exact .treasury .capitalReserve hf.f1 hf.f2 hf.f3 hf.f4 (Or.inl rfl) (Or.inr hf.f5) (Or.inl ⟨_, hf.f6, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    event := some .capitalization
    treasuryHeld := true
    source := some .capitalReserve
    overProRata := true
    date := some 20000526 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Dividend.Cases.C2005Du8924
