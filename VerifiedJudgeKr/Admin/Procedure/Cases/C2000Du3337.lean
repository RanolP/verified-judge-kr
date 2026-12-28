import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2001-04-13 선고 2000두3337 (영업허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-04-13_2000두3337.md` (sha256 `649525cb6cc01498…`).
문장 대장: `docs/admproc21/ledger/2000두3337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2000Du3337

namespace I1

/-!
## 쟁점 2000두3337-1 — 보정용

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어겼다
[s10] 원문: "이 사건 처분이 위법하지 아니하다고 판단하고 말았으니, 여기에는 청문절차에 관한 법리를 오해한 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: exception_by_nature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고에 대하여 유기장업허가를 취소하는 이 사건 처분" -/
  f1 : w.act = .licenseRevocation
  /-- [s7] 원문: "원고에 대하여 유기장업허가를 취소하는 이 사건 처분" -/
  f2 : w.person = .addressee
  /-- [s7] 원문: "원고가 유기장업을 운영하면서" -/
  f3 : w.subject = .general
  /-- [s7] 원문: "1999. 1. 25. 원고에 대하여 유기장업허가를 취소하는 이 사건 처분을 한 사실" -/
  f4 : w.dispDate = 19990125
  /-- [s7] 원문: "청문을 실시하지 않은 채" -/
  f5 : w.hearingHeld = false
  /-- [s10] 원문: "두 차례에 걸쳐 발송한 청문통지서가 모두 반송되어 온 것이 행정절차법 제21조 제4항 제3호에 정한 청문을 실시하지 않아도 되는 예외 사유에 해당한다고 단정하여, 원고가 청문일시에 불출석하였다는 이유로" -/
  f6 : w.grounds = [.absent]
  /-- [s7] 원문: "유기장업허가를 취소하는 이 사건 처분" -/
  f7 : w.basis = .hygieneRevocation

theorem holding (w : World) (hf : Findings w) : HearingUnlawful w := by
  have hb : HearingByOther w := Or.inr (Or.inl hf.f7)
  refine ⟨by simp [Disposition, hf.f1], Or.inr hb, ⟨Or.inl hf.f2, Or.inl hb, ?_⟩, ?_⟩
  · intro h
    simp [HearingDone, hf.f5] at h
  · rintro (⟨g, hg, h⟩ | ⟨hg, _⟩)
    · simp [hf.f6] at hg
      subst hg
      exact h
    · simp [hf.f6] at hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 19990125
    grounds := [.absent]
    basis := .hygieneRevocation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2000Du3337
