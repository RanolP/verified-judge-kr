import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2021-12-30 선고 2019도16259 (아동·청소년의성보호에관한법률위반(음란물제작·배포등)·아동·청소년의성보호에관한법률위반(음란물소지)·정보통신망이용촉진및정보보호등에관한법률위반(음란물유포))

원문: precedent-kr `형사/대법원/대법원_2021-12-30_2019도16259.md` (sha256 `07e302e50f95b37e…`).
문장 대장: `docs/jeop326/ledger/2019도16259.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2019Do16259

namespace I1

/-!
## 쟁점 2019도16259-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s39] 원문: "공소제기 검사의 간인이 없더라도 이 사건 공소장은 유효하므로 이 사건 공소장 제출에 의한 공소제기는 그 절차가 법률의 규정에 위반하여 무효인 때(형사소송법 제327조 제2호)에 해당한다고 할 수 없다."

**미증명** (rule_gap): 다툰 사유는 공소장의 간인 누락이다. 간인이 없어도 일체성이 인정되고 같은 검사가 작성했다고 인정되면 유효하다는 법리와 그 사실(간인, 쪽수의 연속, 별지의 일치)을 담을 필드·술어가 없다. 기명날인·서명이 있으므로 ¬ SignatureVoid는 증명되지만 다툰 사유가 아니어서 결론으로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "공소제기 검사의 기명날인 및 서명이 되어 있다." -/
  f1 : w.prosecutorSigned = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prosecutorSigned := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2019Do16259
