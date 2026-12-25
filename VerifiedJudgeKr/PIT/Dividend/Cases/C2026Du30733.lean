import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2026-09-10 선고 2026두30733 (배당소득세부과처분취소등청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-09-10_2026두30733.md` (sha256 `d0ab001ac79de0b8…`).
문장 대장: `docs/pit17/ledger/2026두30733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2026Du30733

namespace I1

/-!
## 쟁점 2026두30733-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s24] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: surplus
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 주주들은 무상주를 취득하였다" -/
  f1 : w.bonusShares = true
  /-- [s13] 원문: "원고의 주주들" -/
  f2 : w.holder = true
  /-- [s13] 원문: "자본에 전입하였고" -/
  f3 : w.event = some .capitalization
  /-- [s11] 원문: "주식양도차익 27,789,292,268원을 자본잉여금 항목에 계상" -/
  f4 : w.source = some .transferGain

theorem holding (w : World) (hf : Findings w) : DeemedDividend w := by
  exact .capitalization .transferGain hf.f2 hf.f3 hf.f4 (Or.inr (Or.inl rfl)) hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusShares := true
    holder := true
    event := some .capitalization
    source := some .transferGain }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2026Du30733
