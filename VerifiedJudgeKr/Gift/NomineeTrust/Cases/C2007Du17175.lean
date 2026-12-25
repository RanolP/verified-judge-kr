import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2011-09-08 선고 2007두17175 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-08_2007두17175.md` (sha256 `b5679546f70a1f5b…`).
문장 대장: `docs/gift45/ledger/2007두17175.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2007Du17175

namespace I1

/-!
## 쟁점 2007두17175-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s14] 원문: "명의신탁약정에 따라 실제 소유자가 아닌 제3자 명의로 이루어진 등기 등이 강행법규 위반 등으로 인하여 무효라는 이유만으로 이 사건 법률조항 본문의 적용이 배제되는 것은 아니라고 할 것이다"

**미증명** (rule_gap): 쟁점은 타인 명의의 자기주식 취득이 강행법규 위반으로 무효여도 본문이 적용되는가이다. 규칙에는 등기등의 효력(무효)을 다루는 법리가 없고(rules_notes.md '가져오지 않은 것'), World에도 등기등이 무효라는 사실을 적을 어휘가 없다. 대법원도 이 쟁점과 조세회피 목적 쟁점에서 원심의 법리오해를 지적해 파기환송했을 뿐이다. 부분 증명한 NameLent w에서 Deemed w가 바로 나오지만, 다툰 무효 논점을 규칙이 판정하지 않으므로 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s10] 원문: "나머지 미처분주식 492,720주 중 362,210주(이하 ‘이 사건 자기주식’이라고 한다)" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "362,210주(이하 ‘이 사건 자기주식’이라고 한다)를 이 사건 개인주주들 앞으로 명의개서하였으며" -/
  f3 : w.record = .shareRegister
  /-- [s10] 원문: "2000. 12. 31. 나머지 미처분주식 492,720주 중 362,210주(이하 ‘이 사건 자기주식’이라고 한다)를 이 사건 개인주주들 앞으로 명의개서하였으며" -/
  f4 : w.regDate = some 20001231
  /-- [s10] 원문: "2001. 11. 9. 위 362,210주와 이 사건 개인주주들 앞으로 명의개서되지 않은 나머지 130,510주 합계 492,720주 전부를 원고 회사 명의로 실명전환한 사실" -/
  f5 : w.returnKind = .assetToTrustor ∧ w.returnDate = some 20011109

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고 회사가 이 사건 자기주식에 관하여 이 사건 개인주주들과 명의신탁약정을 함에 있어" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w := by
  refine ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    record := .shareRegister
    regDate := some 20001231
    returnKind := .assetToTrustor
    returnDate := some 20011109
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두17175-2 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s19] 원문: "이와 다른 원심의 판단에는 명의신탁재산의 증여의제 및 조세회피 목적에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: avoidance_any_tax, avoidance_incidental
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "이 사건 자기주식을 원고 회사 명의로 실명전환하여 매각할 경우 발생할 법인세 부담을 회피하려는 의도도 있었다고 봄이 상당하다" -/
  a1 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NoAvoidance w := by
  apply not_noAvoidance_of_avoidance
  · simp [Lacks, hf.f1]
  · exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    avoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2007Du17175
