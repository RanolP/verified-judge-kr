import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2007-10-25 선고 2007도4961 (특정경제범죄가중처벌등에관한법률위반(수재등)·배임수재)

원문: precedent-kr `형사/대법원/대법원_2007-10-25_2007도4961.md` (sha256 `5cdaec642de9a3dc…`).
문장 대장: `docs/jeop326/ledger/2007도4961.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2007Do4961

namespace I1

/-!
## 쟁점 2007도4961-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s8] 원문: "이 사건 공소의 제기는 위 검사의 의사에 의하여 적법하게 이루어진 것으로 인정된다고 판단하였는바, 관련 법령과 기록에 비추어 살펴보면 원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있다."

이 판결이 스스로 세운 법리로 증명함: signature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공소제기 검사인 공소외인의 성명이 인쇄되어 있었고, 그 옆에 공소제기 검사의 인장이 찍혀 있었으므로" -/
  f1 : w.prosecutorSigned = some true
  /-- [s8] 원문: "기명날인이 된 공소장에 서명을 추가함으로써" -/
  f2 : w.signatureCured = some true

theorem holding (w : World) (hf : Findings w) : ¬ SignatureVoid w := by
  intro h
  simpa [hf.f1] using h.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prosecutorSigned := some true
    signatureCured := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2007Do4961
