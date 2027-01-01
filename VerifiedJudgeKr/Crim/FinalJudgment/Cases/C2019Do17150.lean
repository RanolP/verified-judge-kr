import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2021-12-16 선고 2019도17150 (사기)

원문: precedent-kr `형사/대법원/대법원_2021-12-16_2019도17150.md` (sha256 `d6c737624ce4c6d8…`).
원심: 의정부지방법원 2019-10-31 선고 2019노2065, precedent-kr `형사/하급심/의정부지방법원_2019-10-31_2019노2065.md` (sha256 `d49eb06961734430…`).
문장 대장: `docs/jeop326/ledger/2019도17150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2019Do17150

namespace I1

/-!
## 쟁점 2019도17150-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s15] 원문: "이 사건 공소제기의 절차가 법률의 규정을 위반하여 무효인 때에 해당한다는 원심의 결론은 옳다."

이 판결이 스스로 세운 법리로 증명함: signature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공소를 제기한 검사의 기명만 있을 뿐 서명 또는 날인이 없다." -/
  f1 : w.prosecutorSigned = some false
  /-- [원심 의정부지방법원 2019-10-31 선고 2019노2065 · a22] 원문: "검사의 서명 또는 날인이 되어 있지 아니한 사실을 알 수 있다"
  상급심에서 파기·배척되지 않음: 항소심이 재판할 때 기록으로 인정한 사실이다. 그때까지 보완되지 않았고 항소심은 보완을 요구하지 않았다(a32). 대법원은 추완이 제1심에서만 허용된다는 부분만 적절하지 않다고 하고 무효라는 결론은 옳다고 했다(s15). -/
  f2 : w.signatureCured = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.specialCircumstance = none

theorem holding (w : World) (hf : Findings w) : Dismiss327 w := by
  exact dismiss_of_signature w ⟨hf.f1, by simp [hf.f2], Or.inl (by simp [hf.f3])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prosecutorSigned := some false
    signatureCured := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2019Do17150
