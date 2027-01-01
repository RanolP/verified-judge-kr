import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2018-10-12 선고 2017다221501 (공탁금출급청구권확인청구의소)

원문: precedent-kr `민사/대법원/대법원_2018-10-12_2017다221501.md` (sha256 `6c506bf1456b14c9…`).
문장 대장: `docs/corpnull429/ledger/2017다221501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2017Da221501

namespace I1

/-!
## 쟁점 2017다221501-1 — 보정용

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s29] 원문: "원고들은 대외적으로 이 사건 주식의 소유자이고, 원고들에게 이 사건 이익배당금 지급청구권을 포함한 주주권이 귀속된다"

**미증명** (no_facts): 회사 성립일이나 신주 납입기일, 양도 때 또는 그 뒤에 6월이 지났다는 인정 구절이 없다. 6월 경과는 법리 문장(s15)에만 나온다. 주권이 발행된 적이 없다는 구절만으로는 AfterSix도 Cured도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고들은 2009. 7. 29." -/
  f1 : w.transferOn = some 20090729
  /-- [s20] 원문: "주식양도담보계약을 체결하였다" -/
  f2 : w.transferMade = some true
  /-- [s24] 원문: "이 사건 주식의 주권은 발행된 적이 없고" -/
  f3 : w.certIssued = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.transferMade = some true ∧ w.certIssued = some false := by
  exact ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferOn := some 20090729
    transferMade := some true
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다221501-2 — 보정용

법원의 결론: 경합하는 양수인·압류채권자보다 앞선다
[s28] 원문: "원고들이 이러한 대항요건을 갖춘 이후에야 주식양도담보권설정자 소외인을 채무자로 하는 피고의 압류명령이 삼정하우징에게 송달된 이상, 원고들은 이 사건 주식에 관한 권리를 적법하게 행사할 수 있다"

이 판결이 스스로 세운 법리로 증명함: dated_certificate, order_by_arrival
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "삼정하우징은 2010. 11. 30. 확정일자 있는 증서로 위 주식양도담보를 승낙하였다" -/
  f1 : w.perfectedOn = some 20101130
  /-- [s22] 원문: "피고를 채권자로 한 이 사건 주식 압류통지가 2012. 11. 26. 삼정하우징에 송달되었다" -/
  f2 : w.rivalOn = some 20121126
  /-- [s24] 원문: "이 사건 주식의 주권은 발행된 적이 없고" -/
  f3 : w.certIssued = some false

theorem holding (w : World) (hf : Findings w) : Prior w := by
  exact ⟨hf.f3, _, hf.f1, Or.inr ⟨_, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    perfectedOn := some 20101130
    rivalOn := some 20121126
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017다221501-3 — 보정용

법원의 결론: 회사에 대하여 주주권을 행사할 수 있다
[s30] 원문: "이는 원고들이 주주명부상 명의개서를 마치지 않았다고 하더라도 마찬가지이다"

**미증명** (rule_conflict): 법원은 명의개서가 없어도 원고들이 권리를 적법하게 행사할 수 있고 이익배당금 지급청구권을 포함한 주주권이 귀속된다고 했다(s28~s30, s35). 규칙(MayExercise)은 명부에 없으면 명의개서 청구가 부당하게 거절·지연된 때에만 행사를 인정한다. 판결문에는 청구나 거절이 있었다는 말이 없어, 그런 일이 없었다고 보면 규칙은 반대 결론을 낸다(그 점도 적혀 있지 않아 반대 결론을 정식으로 증명한 것은 아니다). 이 판결은 2015다248342 전원합의체 뒤의 것이고, 회사가 이미 혼합공탁한 배당금을 두고 양도담보권자와 압류채권자가 다툰 사건이다. 회사에 대한 행사와 제3자와의 사이에서의 귀속을 규칙이 나누지 못한 데서 온 차이로 볼 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고들은 이 사건 주식에 관해 주주명부에 명의개서를 하지 않았다" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2017Da221501
