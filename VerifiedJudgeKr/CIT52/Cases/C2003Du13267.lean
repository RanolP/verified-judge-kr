import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-01-13 선고 2003두13267 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-13_2003두13267.md` (sha256 `2c8e18ecd40df02b…`).
문장 대장: `docs/cit52/ledger/2003두13267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du13267

namespace I1

/-!
## 쟁점 2003두13267-1 — 보정용

법원의 결론: 부인하지 않는다
[s11] 원문: "이 사건 주식이 시행령 제46조 제2항 제3호 소정의 ‘무수익자산’에 해당하지 않는다고 한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제3호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 1997. 5. 23. 특수관계자인 소외 2로부터 소외 3 회사 발행 주식 3,862,000주(이하 ‘이 사건 주식’이라 한다)를 193억 1,000만 원에 매수" -/
  f3 : w.form = .purchase
  /-- [s10] 원문: "1997. 5. 23." -/
  f4 : w.actDate = 19970523
  /-- [s10] 원문: "193억 1,000만 원에 매수" -/
  f5 : w.price = 19310000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 원고의 수익파생에 공헌하지 못하였다거나 원고의 수익과 관련이 없는 자산으로서 그 자산의 운용으로 수익을 얻을 가망성이 희박한 무수익자산에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.noYield
  /-- [s13] 원문: "시행령 제46조 제2항 제4호 소정의 자산을 시가를 초과하여 매입한 것에 해당한다고 보기는 어렵다" -/
  a2 : ¬ Above w
  /-- [s10] 원문: "특수관계자인 소외 2" -/
  a3 : Related w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp only [TypeMet, hf.f3] at ht
  exact ht.elim ha.a2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    actDate := 19970523
    price := 19310000000
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_, ?_, Or.inl ⟨.officerOrEmployee, ?_, trivial⟩⟩⟩
  · simp [model, World.base]
  · intro ⟨m, hm, _, _⟩
    cases hm <;> simp_all [model, World.base, ComparableOk]
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2_Ga

/-!
## 쟁점 2003두13267-2-가 — 보정용

법원의 결론: 부인하지 않는다
[s13] 원문: "시행령 제46조 제2항 제4호 소정의 자산을 시가를 초과하여 매입한 것에 해당한다고 보기는 어렵다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제3호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s13] 원문: "원고는 1997. 5. 23. 소외 2로부터 이 사건 주식 전부를 193억 1,000만 원에 매수하였고" -/
  f3 : w.form = .purchase
  /-- [s13] 원문: "1997. 5. 23." -/
  f4 : w.actDate = 19970523
  /-- [s13] 원문: "193억 1,000만 원에 매수" -/
  f5 : w.price = 19310000000
  /-- [s13] 원문: "소외 7 회사가 소외 4 회사로부터 역시 이 사건 주식 전부를 230억 6,216만 5,000원에 일괄 매수하였으며" -/
  f6 : ({ amount := 23062165000 } : Comparable) ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주식이 원고의 수익파생에 공헌하지 못하였다거나 원고의 수익과 관련이 없는 자산으로서 그 자산의 운용으로 수익을 얻을 가망성이 희박한 무수익자산에 해당한다고 보기는 어렵다" -/
  a1 : ¬ w.noYield
  /-- [s13] 원문: "시행령 제46조 제2항 제4호 소정의 자산을 시가를 초과하여 매입한 것에 해당한다고 보기는 어렵다" -/
  a2 : ¬ Above w
  /-- [s10] 원문: "특수관계자인 소외 2" -/
  a3 : Related w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, ht, _⟩
  simp only [TypeMet, hf.f3] at ht
  exact ht.elim ha.a2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    actDate := 19970523
    price := 19310000000
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 23062165000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ?_⟩, ⟨?_, ?_, Or.inl ⟨.officerOrEmployee, ?_, trivial⟩⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · intro ⟨m, hm, _, _⟩
    cases hm <;> simp_all [model, World.base, ComparableOk]
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I2_Ga

namespace I2_Na

/-!
## 쟁점 2003두13267-2-나 — 보정용

법원의 결론: 부인하지 않는다
[s17] 원문: "원심의 위와 같은 증거취사와 사실인정 및 판단은 정당한 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고의 이 사건 주식매입 및 담보제공 행위로 인하여 소외 2가 위 주식 매매대금 상당의 이익을 분여받았다고 보기는 어렵고" -/
  a1 : ¬ w.benefitConferred
  /-- [s16] 원문: "원고의 위와 같은 일련의 행위가 건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 비정상적인 행위로서 부당행위계산 부인의 대상에 해당한다고 보기는 어렵다" -/
  a2 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  intro ⟨_, _, hn⟩
  exact ha.a2 hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2_Na

end VJK.CIT52.Cases.C2003Du13267
