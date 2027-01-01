import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2022-09-15 선고 2018두37755 (증여세연대납세의무자지정통지처분등취소[기존 주식에 대한 명의신탁 증여의제와 별도로, 기존 주식의 담보대출금으로 취득한 신 주식에 대하여 증여의제 규정을 중복 적용하여 증여세를 부과하고, 명의신탁자를 기준으로 부정행위 유무를 판단하여 부당무신고가산세를 부과한 사안])

원문: precedent-kr `세무/대법원/대법원_2022-09-15_2018두37755.md` (sha256 `009bed675301e4be…`).
문장 대장: `docs/gift45/ledger/2018두37755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2018Du37755

namespace I1

/-!
## 쟁점 2018두37755-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s22] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: pledged_loan_new_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "효성 등 주권상장법인의 주식을 보유하였다" -/
  f1 : w.asset = .share
  /-- [s20] 원문: "새로운 주식을 취득하여 동일인 명의로 명의개서를 하였다" -/
  f2 : w.record = .shareRegister
  /-- [s20] 원문: "기존 명의신탁 주식을 담보로 받은 대출금으로 새로운 주식을 취득하여" -/
  f3 : w.origin = .pledgedLoan
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것)" -/
  f4 : w.lawBefore = some 13557

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고는 주식회사 효성(이하 ‘효성’이라 한다) 및 그 계열사의 임직원과 친인척 등의 명의로 효성 등 주권상장법인의 주식을 보유하였다" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ NewTrust w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, Or.inr (Or.inr (Or.inl hf.f3))⟩
  · simp [Has, hf.f4]
  · simp [Target, hf.f1]
  · simp [Recorded, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    asset := .share
    record := .shareRegister
    origin := .pledgedLoan
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두37755-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s22] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): Repeated w에는 바탕이 된 기존 명의신탁 주식이 증여의제로 과세되었거나 과세될 수 있다는 것(PriorCovered: priorTaxed 사실 또는 priorDeemable 판단)이 필요한데, 판결문에는 이 사건 기존 명의신탁 주식에 관해 그것을 말하는 구절이 없다(s18은 일반 법리이고, s13의 부과처분은 차명주식 전체에 관한 것으로 기존 주식이 과세되었는지 가리지 않는다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "효성 등 주권상장법인의 주식을 보유하였다" -/
  f1 : w.asset = .share
  /-- [s20] 원문: "새로운 주식을 취득하여 동일인 명의로 명의개서를 하였다" -/
  f2 : w.record = .shareRegister
  /-- [s21] 원문: "새로운 주식에 관한 명의개서가 이루어지기 전에 기존 명의신탁 주식을 매도하여 그 매도대금으로 해당 대출금을 변제한 경우" -/
  f3 : w.origin = .loanRepaidBeforeEntry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고는 주식회사 효성(이하 ‘효성’이라 한다) 및 그 계열사의 임직원과 친인척 등의 명의로 효성 등 주권상장법인의 주식을 보유하였다" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : PriorCovered w → ¬ w.severed → Repeated w := by
  intro h hs
  refine Or.inl ?_
  simp only [hf.f3]
  exact ⟨h, hs⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister
    origin := .loanRepaidBeforeEntry
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I6

/-!
## 쟁점 2018두37755-6 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s66] 원문: "원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 잘못이 없다"

**미증명** (rule_gap): 원심은 소외 3 명의 카프로 주식을 소외 3의 실명주식으로 보았고(원심 a101-a102) 대법원이 수긍했다(s66). 그러나 다툼 자체가 그 주식이 원고의 차명주식인지이고, 규칙에서 이는 평가적 원시 술어 ownerDiffers 하나여서 ¬ w.ownerDiffers를 받으면 결론을 전제로 받는 것이 된다. 그 아래 사실(매도·반환청구 소송의 패소)에서 끌어내는 규칙은 없다. 소외 1·2 명의 부분은 원심이 차명주식이라고 인정하기에 부족하다고만 했다(a91).
-/

end I6

end VJK.Gift.NomineeTrust.Cases.C2018Du37755
