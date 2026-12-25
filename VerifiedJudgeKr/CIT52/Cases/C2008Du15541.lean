import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-10-28 선고 2008두15541 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-10-28_2008두15541.md` (sha256 `294e1af1cdefcb45…`).
원심: 서울고등법원 2008-08-20 선고 2007누25079, precedent-kr `세무/하급심/서울고등법원_2008-08-20_2007누25079.md` (sha256 `5460d27da44f54d2…`).
제1심: 춘천지방법원 2007-07-20 선고 2004구합2057, precedent-kr `세무/하급심/춘천지방법원_2007-07-20_2004구합2057.md` (sha256 `d5b19913191f3a69…`).
문장 대장: `docs/cit52/ledger/2008두15541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008Du15541

namespace I1

/-!
## 쟁점 2008두15541-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 유형 요건을 뒷받침하는 구절이 없다. 판결문은 제2 회사채 취득이 시행령 제88조 제1항의 어느 호에 해당하는지, 시가 이자율이 얼마인지, 이익을 분여했는지를 말하지 않는다. 오히려 약정 이자율이 당좌대월이자율보다 높았다고 하므로 저율 대부(Below)를 사실에서 끌어낼 수 없다. 법원이 든 사정(완전 자본잠식으로 원리금 회수가능성이 현저히 낮은데 이자를 만기에 일시 상환받는 조건)은 World 어휘에 없다. [하급심 보강] 제1심(원심 인용)에서 제2 회사채 약정 이자율(연 13%)은 찾았으나, 당좌대월이자율 수치·시가 이자율·적용 호를 말하는 인정사실은 하급심에도 없다. 특수관계도 '실질적 최대주주로서 법인세법상 특수관계자'(b77)라는 평가만 있고 출자비율이 없어 Related는 판단 전제로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항" -/
  f1 : w.decreeBefore = some 17457
  /-- [s12] 원문: "이 사건 제1, 2 회사채를 이용하여 소외 3 주식회사에 자금을 대여한 것" -/
  f2 : w.form = .lending
  /-- [s12] 원문: "제2 회사채의 경우 비록 이자율이 당시의 당좌대월이자율보다 높기는 했지만" -/
  f3 : w.overdraftRate < w.price
  /-- [s12] 원문: "원리금 만기상환 조건으로 발행되었음에도" -/
  f4 : w.fixedTerm = true
  /-- [s12] 원문: "소외 3 주식회사에 자금을 대여한 것" -/
  f5 : w.toBusiness = true
  /-- [s12] 원문: "그 모기업인 원고의 입장에서는" -/
  f6 : ∃ (r : Option Nat) (b : Nat) (d : Bool), Tie.investee r b d ∈ w.tiesFromTaxpayer
  /-- [제1심 춘천지방법원 2007-07-20 선고 2004구합2057 · b78] 원문: "이자율 연13%로서 원금과 이자를 만기에 일시상환하는 조건으로 제2회사채를 발행하였는데"
  상급심에서 파기·배척되지 않음: 원심(a16)은 제1심 이유를 인용했고 고친 부분(a19-a38)에 이 구절은 없다(a16은 '1.항, 2.항'이라고 적었으나 a21·a22가 고친 12면·13면 문구가 제1심 판단 부분 b84·b89의 것이어서 이 부분도 인용 대상이다). 원고 상고이유 제1점은 업무무관 가지급금·부당행위계산부인의 법리오해를 다투었고 대법원은 원심의 사실인정을 전제로 판단을 수긍했다(s12, s13). 대법원도 제2 회사채 이자율이 당좌대월이자율보다 높았다는 같은 사실을 적고 있다. -/
  f7 : w.price = 1300

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고가 특수관계자인 소외 3 주식회사 발행의 이 사건 제1, 2 회사채를 취득할 당시" -/
  a1 : Related w
  /-- [s12] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 있다고 할 수 없어" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ ¬ w.rational := by
  have _ := hf
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .lending
    price := 1300
    fixedTerm := true
    toBusiness := true
    tiesFromTaxpayer := [.investee (some 300)] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by decide, rfl, rfl, ⟨some 300, 0, false, by simp [model]⟩, rfl⟩, ⟨Or.inl ⟨.investee (some 300), by simp [model], by simp [TieQualifies, Investee30, decreeHas, model, World.base]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2008두15541-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "부당행위계산부인 및 업무무관 가지급금에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 회수 지연에 정당한 사유가 있거나 경제적 합리성에 따른 것인지를 원심이 심리하지 않았다는 이유로 파기환송했고, 부인 대상인지 스스로 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항 제6호, 제9호" -/
  f1 : w.decreeBefore = some 17457
  /-- [s20] 원문: "해외 자회사들이 부담하여야 할 D/A 연장이자 및 연체수수료를 거래은행에 지급한 후 해외 자회사들로부터 이를 장기간 회수하지 아니한 사실" -/
  f2 : w.form = .nonCollection
  /-- [s20] 원문: "Medison America 등의 해외 자회사들에게" -/
  f3 : ∃ (r : Option Nat) (b : Nat) (d : Bool), Tie.investee r b d ∈ w.tiesFromTaxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .nonCollection
    tiesFromTaxpayer := [.investee none] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨none, 0, false, by simp [model]⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2008Du15541
