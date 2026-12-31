import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-11-29 선고 2005두9552 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두9552.md` (sha256 `a1c9217fbd071c2c…`).
원심: 서울고등법원 2005-07-20 선고 2004누16425, precedent-kr `세무/하급심/서울고등법원_2005-07-20_2004누16425.md` (sha256 `9f7e46ac144c306e…`).
문장 대장: `docs/cit52/ledger/2005두9552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du9552

namespace I1

/-!
## 쟁점 2005두9552-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "제20조가 정한 부당행위계산에 해당한다 할 것이고"

**미증명** (no_facts): 경제적 합리성 결여를 따로 말하는 구절이 대법원 판결문에도 원심 판결문에도 없다. 대법원은 '조세의 부담을 부당히 감소시킨 것으로 … 부당행위계산에 해당한다'(s12), 원심은 '원고의 소득을 부당하게 감소시킨 부당행위계산에 해당한다'(a150)는 결론만 적었고, 이를 ¬rational로 받으면 결론을 되풀이하게 된다. 특수관계(원심 인정 출자관계)와 유형(이익 분여 판단)은 부분 증명했다. 원심이 계산한 위약금 1,682,668,900원·차임상당액 1,878,026,229원(a155~a163)은 .other 형태에서 쓸 World 어휘가 없어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 ‘구 법인세법’이라고 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s12] 원문: "원고가 위 매매계약을 해제하고도 위약금 및 차임상당 사용이익을 공제하지 아니하고 매매대금을 반환하였음" -/
  f3 : w.form = .other
  /-- [원심 서울고등법원 2005-07-20 선고 2004누16425 · a117] 원문: "소외 3이 100%의 지분을 가져"
  상급심에서 파기·배척되지 않음: 원심 인정사실(다툼 없는 사실 등, a114)이다. 상고이유는 위약금·사용이익 미공제와 해제 자체가 부당행위계산인지에 관한 법리오해·채증법칙 위반이었고 대법원은 모두 배척했으며(s13, s14), 대법원도 '원고와 특수관계에 있는 소외 1 주식회사'라고 전제했다(s12). 파기 사유는 차입금과다법인 지급이자와 가산세 부분뿐이다(s21, s25). -/
  f4 : w.tiesFromTaxpayer = [.investee (some 1000)]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2005-07-20 선고 2004누16425 · a150] 원문: "소외 1 주식회사를 일방적으로 도와주고"
  상급심이 수긍함: [s13] "같은 취지의 원심 판단은 정당하고" -/
  a1 : w.benefitConferred

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨Or.inl ⟨.investee (some 1000), by simp [hf.f4], by simp [TieQualifies, Investee35, hf.f2]⟩, ?_⟩
  simp only [TypeMet, hf.f3]
  exact ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .other
    tiesFromTaxpayer := [.investee (some 1000)]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두9552-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s14] 원문: "원고가 위 매매계약을 해제하였다는 사정만으로 그러한 행위가 구 법인세법 제20조 소정의 부당행위계산에 해당한다고 볼 수 없다 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 ‘구 법인세법’이라고 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s14] 원문: "소외 1 주식회사의 채무불이행으로 인하여 원고가 산본 스포렉스 등에 관한 매매계약을 해제한" -/
  f3 : w.form = .other
  /-- [원심 서울고등법원 2005-07-20 선고 2004누16425 · a117] 원문: "소외 3이 100%의 지분을 가져"
  상급심에서 파기·배척되지 않음: 원심 인정사실(다툼 없는 사실 등, a114)이다. 상고이유는 위약금·사용이익 미공제와 해제 자체가 부당행위계산인지에 관한 법리오해·채증법칙 위반이었고 대법원은 모두 배척했으며(s13, s14), 대법원도 '원고와 특수관계에 있는 소외 1 주식회사'라고 전제했다(s12). 파기 사유는 차입금과다법인 지급이자와 가산세 부분뿐이다(s21, s25). -/
  f4 : w.tiesFromTaxpayer = [.investee (some 1000)]
  /-- [원심 서울고등법원 2005-07-20 선고 2004누16425 · a135] 원문: "이 사건 매매계약이 해제된 1998. 10. 15.까지"
  상급심에서 파기·배척되지 않음: 원심 인정사실(a114, a127~a128)이다. 해제일은 상고이유로 다투어지지 않았고 대법원도 해제 사실을 전제로 판단했다(s14). -/
  f5 : w.actDate = 19981015

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2005-07-20 선고 2004누16425 · a144] 원문: "원고의 이 사건 매매계약 해제행위는 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결한 비정상적인 것이라고 볼 수는 없다"
  상급심이 수긍함: [s14] "같은 취지의 원심 판단은 정당하고" -/
  a1 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _ := hf.f1
  intro ⟨_, _, hn⟩
  exact ha.a1 hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .other
    actDate := 19981015
    tiesFromTaxpayer := [.investee (some 1000)]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du9552
