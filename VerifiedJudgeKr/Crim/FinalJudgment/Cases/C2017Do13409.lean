import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2020-04-29 선고 2017도13409 (야간건조물침입절도·병역법위반·사기·점유이탈물횡령·절도[범칙금 납부기간 도과 전 공소제기한 사건])

원문: precedent-kr `형사/대법원/대법원_2020-04-29_2017도13409.md` (sha256 `f646c4ebc09d239c…`).
원심: 대전지방법원 2017-08-10 선고 2017노1462, precedent-kr `형사/하급심/대전지방법원_2017-08-10_2017노1462.md` (sha256 `9c5899a75ec7e593…`).
문장 대장: `docs/jeop326/ledger/2017도13409.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2017Do13409

namespace I1

/-!
## 쟁점 2017도13409-1 — 보정용

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s15] 원문: "원심판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: notice_blocks
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "경범죄 처벌법 제3조 제1항 제39호 무전취식 행위를 이유로"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f1 : w.prior = some .minorNotice
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "범칙금납부통고서를 받은 사실"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f2 : w.noticeIssued = some true
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "현재까지 피고인은 위 범칙금을 납부하지 않았고"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f3 : w.noticePaid = some false
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "경찰은 피고인에 대하여 즉결심판을 청구한 적이 없는 사실"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f5 : w.quickClaimRejected = some false
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "2017. 1. 31. 위와 같은 공소사실로 피고인에 대하여 공소를 제기한 사실"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f6 : w.prosecutorIndicted = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.noticeObjected = none
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "이 부분 공소사실인 사기 혐의에 대하여 위와 같은 통고처분을 하였음"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f8 : w.noticeActCharged = some true
  /-- [원심 대전지방법원 2017-08-10 선고 2017노1462 · a26] 원문: "신고를 받고 2017. 1. 1. 위 음식점에 출동한 경찰에 의해 현장에서 현행범으로 체포되었다가"
  상급심에서 파기·배척되지 않음: 원심이 증거로 인정한 사실이다. 검사의 상고이유는 통고처분과 즉결심판의 법리였고(s16) 대법원은 원심판단을 수긍했다(s13, s15). -/
  f9 : w.act = some (.dates 20170101 20170101)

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
    noticePaid := some false
    quickClaimRejected := some false
    noticeActCharged := some true
    act := some (.dates 20170101 20170101)
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2017Do13409
