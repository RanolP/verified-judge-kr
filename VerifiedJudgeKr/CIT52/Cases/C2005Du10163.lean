import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-02-24 선고 2005두10163 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-02-24_2005두10163.md` (sha256 `08ab7352d1738989…`).
원심: 서울고등법원 2005-07-15 선고 2004누18780, precedent-kr `세무/하급심/서울고등법원_2005-07-15_2004누18780.md` (sha256 `43db005c551f39df…`).
제1심: 서울행정법원 2004-08-18 선고 2001구18175, precedent-kr `세무/하급심/서울행정법원_2004-08-18_2001구18175.md` (sha256 `7fdda38d27c1fd01…`).
문장 대장: `docs/cit52/ledger/2005두10163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du10163

namespace I1

/-!
## 쟁점 2005두10163-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s8] 원문: "구 법인세법 시행령 제46조 제2항 제7호 단서가 정한 무주택 사용인에 해당한다고 판단하였는바, 위에서 본 법리에 비추어 보면 원심의 위와 같은 판단은 정당한 것으로 수긍된다"

**미증명** (vocab_gap): 법원이 수긍한 것은 '담보대출 원칙 때문에 주택을 먼저 취득한 뒤 3개월 내에 대출받아 취득자금 상환에 쓴 사용인은 무주택 사용인에 해당한다'는 조건부 기준이다. 그 조건을 이루는 사실(담보대출 원칙, 선취득 후 3개월 내 대출, 대출금의 취득자금 상환 사용)을 World 어휘로 옮길 수 없다. World에는 결과인 employeeHousing(무주택 사용인 주택자금 대여) 하나뿐이고, 이를 판단 전제로 받으면 목표 Excepted w와 사실상 같은 말이라 순환이다. 또 이 기준을 채운 구체적 대출을 법원이 확정한 문장도 없다(42명 부분은 파기, 쟁점 2). 특수관계(사용인)만 부분 증명했다. [하급심 보강] 제1심(원심이 그대로 인용, a12~a14)에도 조건을 World 어휘로 옮길 수 있는 인정사실은 없다. 대출 이자율·당좌대월이자율의 수치와 대여일도 없다(b17은 과세관청의 처분 내용일 뿐이다). 더한 것이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s8] 원문: "원고는 사용인에 대한 주택취득자금 대출에 관하여 담보대출을 원칙으로 하고 있고" -/
  f3 : w.form = .lending
  /-- [s8] 원문: "원고는 사용인에 대한 주택취득자금 대출에 관하여" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨.officerOrEmployee, hf.f4, by simp [TieQualifies]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, by simp [model]⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두10163-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "증거없이 사실을 인정한 위법을 저지른 것이고, 이와 같은 위법은 판결에 영향을 미쳤음이 명백하므로, 이 점을 지적하는 취지의 상고논지는 이유가 있다"

**미증명** (court_undetermined): 대법원은 주택 취득 후 대출받은 42명의 대출금이 취득자금 상환에 쓰였다는 원심 인정을 증거 없는 사실인정으로 보아 파기환송했을 뿐, 이들에 대한 대출이 제46조 제2항 제7호 단서(무주택 사용인)에 해당하는지, 부인 대상인지는 정하지 않았다. 저율 대부 여부(이자율·시가)와 경제적 합리성에 관한 구절도 없다. 특수관계(사용인)만 부분 증명했다. [하급심 보강] 제1심(b92, b93)의 42명에 대한 인정 가운데 대출금 사용처 부분은 대법원이 파기한 인정이라 쓸 수 없고, 이자율·시가·대여일의 수치는 하급심에도 없다. 더한 것이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s9] 원문: "기록상 이들에 대한 대출은 모두 주택취득 후 3개월 내에 이루어진 것으로 인정된다" -/
  f3 : w.form = .lending
  /-- [s9] 원문: "원고의 사용인 중 대출 전에 주택을 취득하였으나 대출 당시 그 주택 외에 다른 주택을 소유하고 있지 않았던 소외인 등 42명" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨.officerOrEmployee, hf.f4, by simp [TieQualifies]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, by simp [model]⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du10163
