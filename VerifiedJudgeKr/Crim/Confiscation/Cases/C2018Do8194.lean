import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2018-07-26 선고 2018도8194 (게임산업진흥에관한법률위반·사행행위등규제및처벌특례법위반)

원문: precedent-kr `형사/대법원/대법원_2018-07-26_2018도8194.md` (sha256 `7bfc58d0128d3fd2…`).
문장 대장: `docs/confisc48/ledger/2018도8194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2018Do8194

namespace I1

/-!
## 쟁점 2018도8194-1 — 보정용

법원의 결론: 몰수·추징이 임의적이다(법원의 재량)
[s10] 원문: "필수적 몰수의 대상이 아닌 형법 제48조 제1항에 따른 임의적 몰수의 대상이다"

**미증명** (vocab_gap): 쟁점은 게임산업법 제44조 제2항(필수적 몰수)과 형법 제48조 가운데 무엇이 적용되는가이다. w.basis = .code48이나 w.special = some .unmet을 법원의 판단(s9, s10)에서 받으면 다툰 점의 결론을 받는 순환이다. 그 판단의 바탕인 사실, 곧 범행이 게임산업법 제45조 제4호·제32조 제1항 제2호 등에 해당하는 죄라는 것(s9)은 World의 어휘에 없고, 거기서 제44조 제2항이 적용되지 않는다는 것을 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "압수된 옐로우씨 40대(증 제1호)와 자동진행장치 45대(증 제2호)" -/
  f1 : w.asset = some .tangible
  /-- [s11] 원문: "압수된 증 제1, 2호" -/
  f2 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .tangible
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2018Do8194
