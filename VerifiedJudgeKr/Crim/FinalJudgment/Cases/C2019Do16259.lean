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

이 판결이 스스로 세운 법리로 증명함: missing_seal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2쪽 뒷면부터 별지 [범죄일람표 2] 마지막 장까지 간인이 없다" -/
  f1 : w.sealMissing = some true
  /-- [s25] 원문: "동일한 공소제기 검사가 공소장을 작성한 것으로 보이고" -/
  f2 : w.sameAuthor = some true
  /-- [s24] 원문: "공소제기 검사의 기명날인 및 서명이 되어 있다." -/
  f3 : w.prosecutorSigned = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "이 사건 공소장의 형식과 내용은 연속된 것으로 일체성이 인정되고" -/
  a1 : w.unified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SealMissingOk w := by
  exact ⟨hf.f1, ha.a1, hf.f2, by simp [SignatureVoid, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sealMissing := some true
    unified := True
    sameAuthor := some true
    prosecutorSigned := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2019Do16259
