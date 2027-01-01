import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2009-11-26 선고 2007두5363 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2007두5363.md` (sha256 `eded83134c28f648…`).
원심: 서울고등법원 2007-01-24 선고 2004누1829, precedent-kr `세무/하급심/서울고등법원_2007-01-24_2004누1829.md` (sha256 `5eb02a32aaf1aa5e…`).
제1심: 서울행정법원 2003-12-24 선고 2002구합36270, precedent-kr `세무/하급심/서울행정법원_2003-12-24_2002구합36270.md` (sha256 `de935d9bc321baca…`).
문장 대장: `docs/cit52/ledger/2007두5363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du5363

namespace I1

/-!
## 쟁점 2007두5363-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: new_share_old
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 같다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s11] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것, 이하 같다) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s11] 원문: "이 사건 실권주 559,952주 등도 인수함으로써 소외 주식회사가 발행한 신주 전부를 인수한 사실" -/
  f3 : w.form = .newShare
  /-- [s11] 원문: "1주당 발행가액을 액면가액인 5,000원으로 하여 발행한 신주" -/
  f4 : w.price = 5000
  /-- [s11] 원문: "원고 회사 및 소외 주식회사의 대주주로서 특수관계자인 원고 2" -/
  f5 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [제1심 서울행정법원 2003-12-24 선고 2002구합36270 · b34] 원문: "원고 2는 원고 회사의 주식 24.46%를 보유하고 있어서"
  상급심에서 파기·배척되지 않음: 원심은 제1심 판결 이유를 그대로 인용했다(a25, a27). 원고 회사의 상고이유는 구 시행령 제46조 제2항 제9호 이익 분여의 해석·적용만(s12), 피고들의 상고이유는 분여이익 산정에 쓴 상증세법 시행령 조항의 효력만(s18) 다투었고 원고 2의 원고 회사 지분율은 다투어지지 않았다. 대법원도 원고 2를 '원고 회사 및 소외 주식회사의 대주주'로 적은 원심 인정을 수긍했고(s11, s12), 파기 사유는 이익 산정 부분뿐이다. -/
  f6 : ∃ (h : Holding) (p : Nat), Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 244 ≤ p ∧ p ≤ 245

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "‘출자자 등으로부터 자산을 시가를 초과하여 매입한 경우’에 준하는 행위" -/
  a1 : AboveAny w
  /-- [s11] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 있다고 볼 수 없으므로" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨h, p, hm, hp, hlo, _⟩ := hf.f6
  refine ⟨Or.inl ⟨.shareholder h, hm, ?_⟩, ?_, ha.a2⟩
  · simp only [TieQualifies, NotSmall, hp]
    exact Or.inr (Or.inr (by omega))
  · simp only [TypeMet, hf.f3]
    exact ⟨ha.a1, Or.inl (by simp [OldLaw, hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    price := 5000
    tiesFromTaxpayer := [.shareholder { permille := some 244 }]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨{ permille := some 244 }, by simp [model, World.base]⟩, ⟨{ permille := some 244 }, 244, by simp [model, World.base], rfl, by omega, by omega⟩⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by simp [model, World.base]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du5363
