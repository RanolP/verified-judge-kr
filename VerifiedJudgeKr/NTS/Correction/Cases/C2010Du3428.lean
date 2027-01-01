import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2011-12-08 선고 2010두3428 (제2차납세의무자지정처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2011-12-08_2010두3428.md` (sha256 `f7873f4a0cbdcbcd…`).
문장 대장: `docs/nts22/ledger/2010두3428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2010Du3428

namespace I1

/-!
## 쟁점 2010두3428-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s12] 원문: "원고는 이 사건 부가가치세에 대하여 제2차 납세의무를 부담한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: vat_prelim_fixes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "에 관한 권리와 의무를 포괄하여 양수한 사실" -/
  f1 : w.comprehensiveTransfer = some true
  /-- [s12] 원문: "원고는 2007. 11. 15." -/
  f2 : w.transferredOn = some 20071115
  /-- [s12] 원문: "프리머스가 2007. 10. 24." -/
  f3 : w.returnFiledOn = some 20071024

theorem holding (w : World) (hf : Findings w) : InTransfereeScope w .vatPrincipal := by
  exact ⟨hf.f1, 20071115, hf.f2, FixedByTransfer.vat 20071024 hf.f3 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensiveTransfer := some true
    transferredOn := some 20071115
    returnFiledOn := some 20071024 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두3428-2 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s17] 원문: "원고로서는 이 사건 가산세 및 가산금과 중가산금에 대하여 제2차 납세의무를 부담하지 않고"

이 판결이 스스로 세운 법리로 증명함: penalty_by_assessment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2007. 11. 15. 주식회사 프리머스화정" -/
  f1 : w.transferredOn = some 20071115
  /-- [s12] 원문: "피고는 2007. 12. 5. 프리머스에 이 사건 부가가치세 및 그에 대한 납부불성실가산세 401,400원" -/
  f2 : w.imposedOn = some 20071205

theorem holding (w : World) (hf : Findings w) : ¬ TransfereeLiable w .unpaidPenalty := by
  rintro ⟨⟨_, t, ht, hx⟩, _⟩
  cases hx with
  | penalty d hd hle =>
    rw [hf.f1] at ht
    rw [hf.f2] at hd
    injection ht with ht
    injection hd with hd
    subst ht hd
    exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredOn := some 20071115
    imposedOn := some 20071205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010두3428-3 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s17] 원문: "원고로서는 이 사건 가산세 및 가산금과 중가산금에 대하여 제2차 납세의무를 부담하지 않고"

이 판결이 스스로 세운 법리로 증명함: surcharge_arises
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2007. 11. 15. 주식회사 프리머스화정" -/
  f1 : w.transferredOn = some 20071115
  /-- [s12] 원문: "납부기한을 2007. 12. 31.로 정한 사실" -/
  f2 : w.paymentDueOn = some 20071231

theorem holding (w : World) (hf : Findings w) : ¬ TransfereeLiable w .surcharge := by
  rintro ⟨⟨_, t, ht, hx⟩, _⟩
  cases hx with
  | surcharge d hd hle =>
    rw [hf.f1] at ht
    rw [hf.f2] at hd
    injection ht with ht
    injection hd with hd
    subst ht hd
    exact absurd hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferredOn := some 20071115
    paymentDueOn := some 20071231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Correction.Cases.C2010Du3428
