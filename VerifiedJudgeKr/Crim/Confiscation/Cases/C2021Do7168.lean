import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2021-10-14 선고 2021도7168 (국민체육진흥법위반ㆍ정보통신망이용촉진및정보보호등에관한법률위반(음란물유포))

원문: precedent-kr `형사/대법원/대법원_2021-10-14_2021도7168.md` (sha256 `17e9933b1f23b567…`).
문장 대장: `docs/confisc48/ledger/2021도7168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2021Do7168

namespace I1

/-!
## 쟁점 2021도7168-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s24] 원문: "이 사건 웹사이트 매각을 통해 취득한 대가는 형법 제48조 제1항 제2호, 제2항이 규정한 추징의 대상에 해당하지 않는다"

**미증명** (vocab_gap): 재산 한 몫은 웹사이트를 팔고 현금으로 받은 5,000만 원이다. 인정사실은 범죄에 쓰인 웹사이트를 매각한 대가라는 것인데(s22), 물건이 아닌 무형 재산의 대가라는 관계를 나타내는 Link가 없다(exchanged는 물건의 대가, acquiredOtherwise는 범죄와 무관하거나 범죄가 아닌 별개 행위의 취득). 웹사이트 자체를 재산으로 보아 asset을 무형 재산으로 옮기는 것은 웹사이트가 물건인가라는 다툼에 대한 법원의 판단(s23)을 그대로 받는 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "형법 제48조 제1항 제2호, 제2항에 의하여" -/
  f1 : w.basis = .code48
  /-- [s22] 원문: "현금으로 위 돈을 지급받은 사실이 인정된다" -/
  f2 : w.asset = some .tangible

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .tangible }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2021Do7168
