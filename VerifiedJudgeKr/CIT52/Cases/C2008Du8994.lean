import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-11-11 선고 2008두8994 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2010-11-11_2008두8994.md` (sha256 `a2716df0035536bc…`).
문장 대장: `docs/cit52/ledger/2008두8994.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008Du8994

namespace I1

/-!
## 쟁점 2008두8994-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 원고와 소외 1 주식회사(또는 실권주주)의 특수관계, 특수관계인인 다른 주주에게 분여한 이익, 사업연도·인수일을 말하는 구절이 없다. 시가도 법원은 '인수가액을 시가로 볼 수 없다'고만 했고 구주 거래가격은 '3,000원대', '60% 정도'로만 적혀 있어 시가 금액을 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 제19328호로 개정되기 전의 것) 제88조 제1항 제8호 (나)목" -/
  f2 : w.decreeBefore = some 19328
  /-- [s10] 원문: "원고가 소외 1 주식회사의 신주를 액면가인 1주당 5,000원에 인수" -/
  f3 : w.form = .newShare
  /-- [s10] 원문: "액면가인 1주당 5,000원에 인수" -/
  f4 : w.price = 5000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "경제적 합리성을 결여한 행위라고 봄이 상당하고" -/
  a1 : ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19328
    form := .newShare
    price := 5000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008두8994-2 — 보정용

법원의 결론: 부인하지 않는다
[s17] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 법인세법에 '개정되기 전의 것' 표기가 없어 신·구법은 사업연도 개시일로 가려야 하는데, 사업연도를 말하는 구절이 없다(인수일 1999. 12. 1.만으로는 개시일이 1999. 1. 1. 이후인지 정해지지 않는다). 그래서 구법의 고가매입 의율(OldLaw)을 배제하지 못한다. 새 법이 적용된다는 조건 아래 유형에 해당하지 않음은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 제19328호로 개정되기 전의 것) 제88조 제1항 제8호 (나)목" -/
  f2 : w.decreeBefore = some 19328
  /-- [s16] 원문: "유상증자 시 발생한 실권주 876,878주를 1주당 5,000원에 인수" -/
  f3 : w.form = .newShare
  /-- [s16] 원문: "원고는 1999. 12. 1." -/
  f4 : w.actDate = 19991201
  /-- [s16] 원문: "1주당 5,000원에 인수" -/
  f5 : w.price = 5000
  /-- [s16] 원문: "실권주 876,878주" -/
  f6 : w.qty = 876878

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계자인 실권주주에게 분여한 이익이 없다" -/
  a1 : ¬ w.benefitToRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NewLaw w → ¬ TypeMet w := by
  intro hn ht
  simp only [TypeMet, hf.f3] at ht
  rcases ht.2 with ho | ⟨_, hb⟩
  · simp only [OldLaw, hf.f1] at ho
    simp only [NewLaw, hf.f1] at hn
    exact absurd hn (Nat.not_le.mpr ho)
  · exact ha.a1 hb

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 19328
    form := .newShare
    actDate := 19991201
    price := 5000
    qty := 876878 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2008Du8994
