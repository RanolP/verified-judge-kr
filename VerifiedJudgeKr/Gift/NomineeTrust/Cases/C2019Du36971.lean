import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2020-06-25 선고 2019두36971 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-06-25_2019두36971.md` (sha256 `62ccf414273d55ee…`).
문장 대장: `docs/gift45/ledger/2019두36971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2019Du36971

namespace I2

/-!
## 쟁점 2019두36971-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s28] 원문: "원심의 위와 같은 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나 사실을 오인하거나 명의신탁에 관한 법리를 오해하는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 13557
  /-- [s36] 원문: "SSCP 주식 1,300주" -/
  f2 : w.asset = .share
  /-- [s36] 원문: "2007. 11. 9.경 위 주식에 대해 원고 명의로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "원고는 소외인으로부터 이 사건 SSCP 주식을 명의신탁받았다고 봄이 타당하다고 판단하였다" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두36971-3 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s51] 원문: "2,117주는 2008. 12. 28.경 이미 증여의제 대상이 된 명의신탁 주식이므로, 4차 주식 중 이를 제외한 151,913주가 해당 주주명부 폐쇄일인 2009. 7. 10.경을 기준으로 새로 증여의제 대상이 된 주식에 해당한다"

이 판결이 스스로 세운 법리로 증명함: retained_not_again
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 13557
  /-- [s47] 원문: "SSCP 주식 7,800주" -/
  f2 : w.asset = .share
  /-- [s47] 원문: "2008. 12. 28.경 위 주식에 대해 원고 명의로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister
  /-- [s51] 원문: "계좌를 통해 매도되고 남은 SSCP 주식 2,117주" -/
  f4 : w.origin = .retained

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s51] 원문: "이미 증여의제 대상이 된 명의신탁 주식이므로" -/
  a1 : w.ownerDiffers
  /-- [s51] 원문: "2008. 12. 28.경 이미 증여의제 대상이 된 명의신탁 주식" -/
  a2 : w.priorDeemable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Repeated w := by
  have _ := hf.f3
  refine Or.inl ?_
  simp only [hf.f4]
  exact Or.inr ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    asset := .share
    record := .shareRegister
    ownerDiffers := True
    origin := .retained
    priorDeemable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2019두36971-4 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s52] 원문: "2009. 5. 11. 매수한 6,000주는 이미 증여의제의 대상이 된 3차 주식의 매도대금을 사용하여 동일인 명의로 재취득한 주식이므로, 결국 6,000주를 제외한 145,913주에 대해서만 이 사건 법률조항에 따른 과세를 할 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 13557
  /-- [s49] 원문: "5,683주의 매도대금 75,606,200원은 2009. 5. 11.에 매수한 6,000주의 매수대금으로 사용되었다" -/
  f2 : w.origin = .saleProceeds
  /-- [s57] 원문: "2009. 7. 10.경 그중 151,913주에 대해 원고 명의로 새로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister
  /-- [s48] 원문: "SSCP 주식 합계 8,750주를 매수하였다" -/
  f4 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s52] 원문: "이미 증여의제의 대상이 된 3차 주식" -/
  a1 : w.priorDeemable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.severed → Repeated w := by
  intro hs
  have _ := hf.f3
  refine Or.inl ?_
  simp only [hf.f2]
  exact ⟨Or.inr ha.a1, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    origin := .saleProceeds
    record := .shareRegister
    asset := .share
    priorDeemable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2019두36971-5 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s52] 원문: "결국 6,000주를 제외한 145,913주에 대해서만 이 사건 법률조항에 따른 과세를 할 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 13557
  /-- [s50] 원문: "SSCP 주식은 10,867주이고" -/
  f2 : w.asset = .share
  /-- [s57] 원문: "2009. 7. 10.경 그중 151,913주에 대해 원고 명의로 새로 명의개서를 마쳤다" -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "원고는 소외인으로부터 이 사건 SSCP 주식을 명의신탁받았다고 봄이 타당하다고 판단하였다" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Gift.NomineeTrust.Cases.C2019Du36971
