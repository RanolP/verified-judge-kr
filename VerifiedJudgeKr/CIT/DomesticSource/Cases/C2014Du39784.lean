import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2016-06-10 선고 2014두39784 (법인(원천)세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-06-10_2014두39784.md` (sha256 `6e7f669a41994a06…`).
문장 대장: `docs/cit93/ledger/2014두39784.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2014Du39784

namespace I1

/-!
## 쟁점 2014두39784-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s15] 원문: "원심의 판단에는 이 사건 쟁점조항의 해석에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: delay_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고의 주식매매 대금채권에서 발생한 약정 지연손해금" -/
  f1 : w.delayDamages = true
  /-- [s14] 원문: "한·미 조세조약 제13조 제2항에서 정한 12%의 제한세율" -/
  f2 : w.claimed = some .us
  /-- [s14] 원문: "이 사건 소득이 이 사건 쟁점조항에서 정한 이자에 해당" -/
  f3 : w.asserted = .interest

theorem holding (w : World) (hf : Findings w) : ¬ Shielded w := by
  intro ⟨s, _, _, hr⟩
  simp [Relief, hf.f3, hf.f1] at hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delayDamages := true
    claimed := some .us
    asserted := .interest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2014Du39784
