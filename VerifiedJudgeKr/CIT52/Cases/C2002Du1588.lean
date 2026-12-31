import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-09-23 선고 2002두1588 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-23_2002두1588.md` (sha256 `030d18f671c50d86…`).
문장 대장: `docs/cit52/ledger/2002두1588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du1588

namespace I1

/-!
## 쟁점 2002두1588-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s11] 원문: "구 법인세법 제20조 소정의 부당행위계산에 해당하고"

**미증명** (no_facts): 특수관계의 근거가 '같은 그룹의 계열사'·'같은 그룹의 홍콩 현지법인'이라는 구절뿐이고 출자관계 등을 말하는 구절이 없다. 판결문이 적용한 구 시행령(제15970호 전)에서는 계열회사라는 사실만으로 TieQualifies가 나오지 않아 Related w를 끌어낼 수 없다. 유형 해당과 경제적 합리성 결여만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s11] 원문: "PX제품{파라크실렌(para xylen), 이하 ‘PX제품’이라 한다}을 저가로 공급한 행위" -/
  f3 : w.form = .transfer
  /-- [s11] 원문: "같은 그룹의 계열사인 소외 2 회사에게" -/
  f4 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "저가로 공급한 행위" -/
  a1 : Below w
  /-- [s11] 원문: "모두 영리를 목적으로 하는 법인 또는 합리적인 경제인으로서 행하기 어려운 비정상적인 거래로 봄이 상당하므로" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 0
    tiesFromTaxpayer := [.groupAffiliate none]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, by simp [model, World.base]⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두1588-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s33] 원문: "1996. 5.분 거래는 부당행위계산에 해당하지 않는다고 판단하였다"

**미증명** (rule_gap): 법원이 받아들인 원심 판단은 '공급한 가격은 시가보다 현저하게 낮은 가격이라고 보기에 부족하다'는 것이다. 이는 시가보다 낮지 않다(¬ Below w)는 말도, 경제적 합리성이 있다(w.rational)는 말도 아니어서 그렇게 옮기면 구절보다 더 말하게 된다. 규칙의 Below는 구 시행령 체계에서 차액 기준이 없어 '현저히 낮지 않다'는 판단으로 부인을 막는 길이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s33] 원문: "소외 1 회사가 1996. 5.에 PX제품을 공급한 거래" -/
  f3 : w.form = .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2002Du1588
