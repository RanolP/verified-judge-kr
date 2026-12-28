import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1998-06-12 선고 97도3126 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1998-06-12_97도3126.md` (sha256 `daddff94a917d061…`).
문장 대장: `docs/badcheck2/ledger/97도3126.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C97Do3126

namespace I1

/-!
## 쟁점 97도3126-1 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s10] 원문: "피고인은 위 당좌수표가 지급되지 아니하게 한 데에 대하여 형사상의 죄책을 부담하여야 한다고 할 것이다."

**미증명** (no_facts): 발행 당시 지급되지 않으리라는 예견, 피고인의 발행인 지위, 보충권의 범위·시효에 관한 인정 구절이 없다(지위는 공소사실의 기재로만 나온다). 법원은 다툰 점인 수표 해당성만 판단하고 죄책을 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "대출금채무에 대한 견질용 담보로 발행된 것으로" -/
  f2 : w.act = some .delivered
  /-- [s8] 원문: "발행일을 1992. 12. 4.로 각 보충하여" -/
  f3 : w.faceDate = some (.on 19921204)
  /-- [s8] 원문: "1992. 12. 5.에 다시 지급제시하여 부도처리된 사실이 인정된다" -/
  f4 : w.presentDate = some 19921205
  /-- [s9] 원문: "새로이 지급제시를 함으로써 다시 무거래로 지급거절된 사실을 알 수 있고" -/
  f5 : w.refusal = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Issued w ∧ PresentedInTime w ∧ RefusedForListedCause w := by
  refine ⟨hf.f2, ?_, Or.inr (Or.inl hf.f5)⟩
  simp [PresentedInTime, hf.f3, hf.f4, dayNum]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    act := some .delivered
    faceDate := some (.on 19921204)
    presentDate := some 19921205
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C97Do3126
