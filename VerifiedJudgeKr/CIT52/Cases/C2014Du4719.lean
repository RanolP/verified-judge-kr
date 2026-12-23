import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2014-08-26 선고 2014두4719 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-08-26_2014두4719.md` (sha256 `44e4c324eedf9090…`).
문장 대장: `docs/cit52/ledger/2014두4719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2014Du4719

namespace I2

/-!
## 쟁점 2014두4719-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 미수금에 대해 실제 받은 이자(거래가액)와 시가 이자율을 말하는 구절이 없어 Below w를 세울 수 없다. 경제적 합리성 결여도 원심의 '정당한 사유 없이 지연'이라는 표현만 있고 대법원은 '판시와 같은 사정'을 옮기지 않은 채 원심 판단을 수긍했을 뿐이라 ¬ w.rational로 받지 않았다. 이 쟁점에 적용된 시행령 표기(제21302호 개정 전)는 법리 문장 s13에만 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "김해 아파트 공사 미수금 및 제주 골프장 공사 미수금의 회수를 정당한 사유 없이 지연하였다" -/
  f2 : w.form = .nonCollection
  /-- [s14] 원문: "로부터 받아야 할 김해 아파트 공사 미수금 및 제주 골프장 공사 미수금" -/
  f3 : w.claimHeld = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "특수관계자인 남광건설" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    form := .nonCollection
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014두4719-3 — 보정용

법원의 결론: 부인하지 않는다
[s22] 원문: "부당행위계산 부인대상에 해당한다고 보기는 어렵고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2010. 2. 18. 대통령령 제22035호로 개정되기 전의 것) 제88조 제1항 제6호" -/
  f2 : w.decreeBefore = some 22035
  /-- [s18] 원문: "원고는 위 각 계약에 따라 남광건설 등에 대여한 금전" -/
  f3 : w.form = .lending
  /-- [s18] 원문: "2007. 3. 1.부터는 가중평균차입이자율을 고려한 연 5.5%로 계산하여" -/
  f4 : w.price = 550
  /-- [s19] 원문: "당좌대출이자율인 연 9%" -/
  f5 : w.overdraftRate = 900
  /-- [s18] 원문: "남광건설, 주식회사 광영토건, 주식회사 남양개발(이하 ‘남광건설 등’이라고 한다)과 자금의 대여·융통에 관한 약정" -/
  f6 : w.toBusiness = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "특수관계자인 남광건설, 주식회사 광영토건, 주식회사 남양개발" -/
  a1 : Related w
  /-- [s22] 원문: "이를 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 거래행위로서 부당행위계산 부인대상에 해당한다고 보기는 어렵고" -/
  a2 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro d
  exact ha.a2 d.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22035
    form := .lending
    price := 550
    overdraftRate := 900
    toBusiness := true
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2014Du4719
