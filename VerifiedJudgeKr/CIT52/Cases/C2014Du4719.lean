import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2014-08-26 선고 2014두4719 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-08-26_2014두4719.md` (sha256 `44e4c324eedf9090…`).
원심: 서울고등법원 2014-02-12 선고 2013누11415, precedent-kr `세무/하급심/서울고등법원_2014-02-12_2013누11415.md` (sha256 `fcb3dedf4e624e14…`).
제1심: 서울행정법원 2013-04-05 선고 2012구합32383, precedent-kr `세무/하급심/서울행정법원_2013-04-05_2012구합32383.md` (sha256 `ab054961864d4233…`).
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

**미증명** (no_facts): 하급심에서 미수금에 대해 이자를 받지 않았다는 인정(a31)은 가져왔으나, 이 미수금(2005~2009 사업연도)의 인정이자에 적용된 시가 이자율과 기산일(loanDate)·사업연도별 적용 시행령을 말하는 구절이 하급심에도 없어 Below w를 세울 수 없다(연 9%는 상고이유 제3점의 대여금에 관한 것이다). 특수관계도 하급심 역시 '특수관계자인 남광건설'(b19)이라고만 적고 출자비율·임원 지위를 적지 않아 판단 전제로 둔다. 경제적 합리성 결여는 원심·제1심 모두 '정당한 사유 없이 지연'이라고만 판단했고(a31, b81) 대법원도 그 판단을 수긍했을 뿐이라 ¬ w.rational로 받지 않았다. 이 쟁점에 적용된 시행령 표기(제21302호 개정 전)는 법리 문장(s13, a30, b80)에만 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "김해 아파트 공사 미수금 및 제주 골프장 공사 미수금의 회수를 정당한 사유 없이 지연하였다" -/
  f2 : w.form = .nonCollection
  /-- [s14] 원문: "로부터 받아야 할 김해 아파트 공사 미수금 및 제주 골프장 공사 미수금" -/
  f3 : w.claimHeld = true
  /-- [원심 서울고등법원 2014-02-12 선고 2013누11415 · a31] 원문: "이에 대한 지연 이자도 받지 않은 점"
  상급심이 수긍함: [s16] "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고" -/
  f4 : w.price = 0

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
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014두4719-3 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s22] 원문: "부당행위계산 부인대상에 해당한다고 보기는 어렵고"

**미증명** (circular): 다툰 점은 대여금의 이자율을 가중평균차입이자율 기준으로 낮춘 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 낮춘 이자율이 시가였는지는 법원이 정하지 않았다(개정 시행령 부칙 제18조 제2항의 제한이 있어도 달리 볼 것이 아니라고만 했다, s22).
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
