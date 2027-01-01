import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2005-01-13 선고 2003두14116 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-13_2003두14116.md` (sha256 `a32e6eca9457fa05…`).
문장 대장: `docs/ntc9/ledger/2003두14116.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2003Du14116

namespace I1

/-!
## 쟁점 2003두14116-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s9] 원문: "감액경정결정의 통지에 관한 법리오해 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: delay_directory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997. 및 1998. 귀속 종합소득세를 고지함에 있어서" -/
  f1 : w.tax = some .income
  /-- [s8] 원문: "과세표준과 세율·세액 및 그 산출근거, 납부기한 등을 기재한 납세고지서에 의하여 적법하게 통지하였고" -/
  f2 : ∀ i ∈ [Item.base, .rate, .amount, .basis, .dueDate], i ∈ w.originalWritten
  /-- [s8] 원문: "과세표준과 세율·세액 등이 기재된 "소송사건의 경정결정 통지"라는 제목의 서면에 의하여 통지하였는바" -/
  f3 : .amount ∈ w.reductionNotice
  /-- [s8] 원문: "2001. 12. 21. 그 세액을 1997. 귀속 121,393,891원, 1998. 귀속 176,505,544원으로 감액경정결정을 한" -/
  f4 : w.reductionDecided = some 20011221
  /-- [s8] 원문: "2002. 2. 20. 원고에게 과세표준과 세율·세액 등이 기재된 "소송사건의 경정결정 통지"라는 제목의 서면에 의하여 통지" -/
  f5 : w.reductionNotified = some 20020220

theorem holding (w : World) (hf : Findings w) : ReductionNoticeOk w ∧ DelayHarmless w := by
  refine ⟨⟨hf.f1, hf.f2, hf.f3⟩, _, _, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    originalWritten := [.base, .rate, .amount, .basis, .dueDate]
    reductionNotice := [.base, .rate, .amount]
    reductionDecided := some 20011221
    reductionNotified := some 20020220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2003Du14116
