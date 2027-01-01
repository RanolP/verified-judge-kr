import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2007-02-08 선고 2005두10200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-02-08_2005두10200.md` (sha256 `312de055861a388b…`).
문장 대장: `docs/gift45/ledger/2005두10200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2005Du10200

namespace I1

/-!
## 쟁점 2005두10200-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "위 명의개서된 주식에 대하여만 명의신탁 주식의 증여의제 규정이 적용된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: proceeds_not_return, share_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s10] 원문: "주식회사 이론테크 주식 14,658주 및 주식회사 시공테크 주식 97,546주" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "위 각 회사의 실질 주주명부상 원고 명의로 명의개서된 사실" -/
  f3 : w.record = .shareRegister
  /-- [s10] 원문: "2000. 12. 31.자로 위 각 회사의 실질 주주명부상 원고 명의로 명의개서된 사실" -/
  f4 : w.regDate = some 20001231
  /-- [s12] 원문: "원고의 이 사건 명의신탁주식 매도대금의 반환" -/
  f5 : w.returnKind = .proceeds

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 명의신탁주식 매수대금이 아닌 이 사건 명의신탁주식 자체" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Returned w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, not_returned_of_proceeds w hf.f5⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    record := .shareRegister
    regDate := some 20001231
    ownerOverall := True
    returnKind := .proceeds }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두10200-2 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "위 명의개서된 주식에 대하여만 명의신탁 주식의 증여의제 규정이 적용된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: share_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s10] 원문: "이 사건 주식 전부에 관하여 증권회사의 고객계좌부에 원고가 소유자로 기재된 사실은 인정되나, 그 중 주식회사 이론테크 주식 14,658주 및 주식회사 시공테크 주식 97,546주에 대하여만 2000. 12. 31.자로 위 각 회사의 실질 주주명부상 원고 명의로 명의개서된 사실" -/
  f2 : w.record = .brokerAccount

theorem holding (w : World) (hf : Findings w) : ¬ Deemed w := by
  apply not_deemed_of_not_recorded
  · simp [Recorded, hf.f2]
  · simp [hf.f2]
  · simp [Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    record := .brokerAccount }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2005두10200-3 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "원고의 이 사건 명의신탁주식 매도대금의 반환을 구법 제31조 제4항에 규정된 ‘증여받은 재산의 반환’으로는 볼 수 없다고 판단하였는바, 관계 법령과 기록에 비추어 살펴보면 위와 같은 원심의 판단은 정당하고"

**미증명** (other): 이 쟁점에서 법원이 낸 결론은 매도대금 반환이 증여받은 재산의 반환이 아니라는 것(¬ Returned w)인데, rules.json의 deemed 허용 목표에 ¬ Returned w가 없다. s12에는 그 주식의 명의개서·등기일을 말하는 구절이 없어 Deemed w를 이 쟁점의 문장만으로 끌어낼 수도 없다(쟁점 1의 s10 인정사실을 가져오면 되지만 s12의 '이 사건 명의신탁주식'이 s10의 명의개서된 주식과 같다는 것은 판결 구조에서 짐작한 것이라 넣지 않았다). 규칙 Returned 자체는 이 법리를 담고 있어 ¬ Returned w를 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s12] 원문: "원고의 이 사건 명의신탁주식 매도대금의 반환" -/
  f2 : w.returnKind = .proceeds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Returned w := by
  intro h
  rcases h.2.1 with h1 | h1 <;> simp [hf.f2] at h1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    returnKind := .proceeds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C2005Du10200
