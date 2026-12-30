import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 대법원 2011-08-18 선고 2010두28373 (부정수급액의반환및추가징수등취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-08-18_2010두28373.md` (sha256 `3f2a92692c76044f…`).
문장 대장: `docs/empins70/ledger/2010두28373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2010Du28373

namespace I1

/-!
## 쟁점 2010두28373-1 — 보정용

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s18] 원문: "그러한 사정만으로 구 고용보험법 제35조 소정의 ‘거짓이나 그 밖의 부정한 방법’으로 신규고용촉진 장려금을 지원받은 것에 해당한다고 볼 수는 없다"

**미증명** (vocab_gap): 순환: 다툰 점이 알선 전에 장려금과 무관하게 고용하기로 확정했는지인데, reqFact의 interviewOnly 값에 '확정됐다고 볼 증거가 없다'는 답이 들어 있고 이를 말하는 구절은 대법원의 판단(s15, s16)뿐이다. 인정사실(알선 없이는 채용할 수 없다고 설명함, 지급대상자가 될 경우 채용하겠다고 약속함)을 그대로 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고로부터 7회에 걸쳐 신규고용촉진 장려금을 지급받은 사실" -/
  f1 : w.program = .subsidy
  /-- [s12] 원문: "원고는 위와 같이 소외 1과 소외 4를 근로자로 채용한 후, 2009. 1. 23.부터 같은 해 10월 15일까지 피고로부터 7회에 걸쳐 신규고용촉진 장려금을 지급받은 사실" -/
  f2 : w.recipient = some .self
  /-- [s12] 원문: "2009. 1. 23.부터 같은 해 10월 15일까지 피고로부터 7회에 걸쳐 신규고용촉진 장려금을 지급받은 사실" -/
  f3 : w.receivedFrom = some 20090123
  /-- [s12] 원문: "2009. 1. 23.부터 같은 해 10월 15일까지 피고로부터 7회에 걸쳐 신규고용촉진 장려금을 지급받은 사실" -/
  f4 : w.receivedTo = some 20091015

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.reqFact = some .interviewOnly → NoFraud w := by
  intro h
  exact Or.inl (by simp [Entitled, h, hf.f1])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .subsidy
    recipient := some .self
    receivedFrom := some 20090123
    receivedTo := some 20091015 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2010Du28373
