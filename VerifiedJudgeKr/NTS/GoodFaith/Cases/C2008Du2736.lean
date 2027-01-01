import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2009-10-29 선고 2008두2736 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2008두2736.md` (sha256 `0bb2c28d342a0b6d…`).
문장 대장: `docs/nts15/ledger/2008두2736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2008Du2736

namespace I1

/-!
## 쟁점 2008두2736-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "원심의 위와 같은 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: not_retroactive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 아파트의 양도라는 과세요건" -/
  f1 : w.tax = some .transferGain
  /-- [s29] 원문: "2005. 12. 29. 이 사건 아파트를 매도한" -/
  f2 : w.eventDate = some 20051229
  /-- [s11] 원문: "거주요건이 처음 도입된 2002. 10. 1.자 소득세법 시행령 개정시" -/
  f3 : w.effectiveFrom = some 20021001

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  exact no_retro_of_dates w 20051229 20021001 (by simp [completion, Tax.kind, hf.f1, hf.f2]) hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .transferGain
    eventDate := some 20051229
    effectiveFrom := some 20021001 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2008Du2736
