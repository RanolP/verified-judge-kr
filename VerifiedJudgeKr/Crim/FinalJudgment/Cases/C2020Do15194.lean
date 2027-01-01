import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2021-04-01 선고 2020도15194 (상습사기ㆍ업무방해)

원문: precedent-kr `형사/대법원/대법원_2021-04-01_2020도15194.md` (sha256 `1eb45e2f3f95def1…`).
문장 대장: `docs/jeop326/ledger/2020도15194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2020Do15194

namespace I1

/-!
## 쟁점 2020도15194-1 — 보정용

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s23] 원문: "이 부분 공소제기는 그 절차가 법률의 규정에 위반하여 무효인 때에 해당한다"

이 판결이 스스로 세운 법리로 증명함: notice_blocks
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "「경범죄 처벌법」제3조 제1항 제39호 무전취식으로 통고처분을 하였다" -/
  f1 : w.prior = some .minorNotice
  /-- [s15] 원문: "무전취식으로 통고처분을 하였다" -/
  f2 : w.noticeIssued = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.noticePaid = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.quickClaimRejected = none
  /-- [s18] 원문: "검사는 2020. 3. 3. 이 사건 범죄사실 전부에 대해 상습사기죄로 공소를 제기하였다" -/
  f6 : w.prosecutorIndicted = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.noticeObjected = none
  /-- [s15] 원문: "제1심 판시 범죄사실 제1항 기재 범행과 관련해서「경범죄 처벌법」제3조 제1항 제39호 무전취식으로 통고처분을 하였다" -/
  f8 : w.noticeActCharged = some true
  /-- [s15] 원문: "같은 날 05:30 무렵 저지른 제1심 판시 범죄사실 제1항 기재 범행" -/
  f9 : w.act = some (.dates 20200223 20200223)

theorem holding (w : World) (hf : Findings w) : Dismiss327 w := by
  exact dismiss_of_notice w ⟨Or.inr hf.f1, hf.f2, by simp [hf.f3], hf.f6, by simp [hf.f5], Or.inl (by simp [hf.f7]),
    Or.inr ⟨hf.f8, by simp [AfterCutoff, AfterCutoffOf, afterRef, cutoff, hf.f1, hf.f9]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prosecutorIndicted := some true
    prior := some .minorNotice
    noticeIssued := some true
    noticeActCharged := some true
    act := some (.dates 20200223 20200223)
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2020Do15194
