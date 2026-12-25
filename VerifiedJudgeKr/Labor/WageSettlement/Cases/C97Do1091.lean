import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1997-08-29 선고 97도1091 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1997-08-29_97도1091.md` (sha256 `10f37787254d7a5c…`).
문장 대장: `docs/wage36/ledger/97도1091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C97Do1091

namespace I1

/-!
## 쟁점 97도1091-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s14] 원문: "근로기준법 제109조 위반죄의 성립에는 영향이 없다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: extension_within14
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s13] 원문: "1995. 2. 15. 근로자들이 퇴사한 후" -/
  f2 : w.endKind = some .retire
  /-- [s13] 원문: "1995. 2. 15. 근로자들이 퇴사한 후" -/
  f3 : w.endDate = some 19950215
  /-- [s13] 원문: "1995. 2. 15. 근로자들이 퇴사한 후 14일이 훨씬 지나 이 사건 근로기준법위반죄로 기소된 후인 1996. 8.경 근로자 김이준 등 9명에게, 같은 해 12.경 근로자 김봉길에게 그 각 체불임금을 지급하여" -/
  f4 : w.paidWithin14 = some false
  /-- [s13] 원문: "근로자와 지급사유 발생일로부터 14일 이내에 기일을 연장하기로 합의한 것이 아니므로" -/
  f5 : w.extAgreed = some false

theorem holding (w : World) (hf : Findings w) : Terminated w ∧ NonPayment w ∧ ¬ Extended w := by
  have _ := hf.f1
  have _ := hf.f3
  refine ⟨?_, nonPayment_since1981 w hf.f3 (by decide) (Or.inl hf.f4), not_extended_of_no_agreement w hf.f5⟩
  simp [Terminated, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 19950215
    paidWithin14 := some false
    extAgreed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C97Do1091
