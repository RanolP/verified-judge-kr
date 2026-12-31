import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2026-08-12 선고 2022두42020 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두42020.md` (sha256 `fa64cbec17b429a7…`).
원심: 부산고등법원(창원) 2022-04-20 선고 2021누10173, precedent-kr `세무/하급심/부산고등법원(창원)_2022-04-20_2021누10173.md` (sha256 `9c06a6adc3c41412…`).
제1심: 창원지방법원 2021-01-28 선고 2019구합53448, precedent-kr `세무/하급심/창원지방법원_2021-01-28_2019구합53448.md` (sha256 `5e0948fe38052a5a…`).
문장 대장: `docs/cit52/ledger/2022두42020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2022Du42020

namespace I4

/-!
## 쟁점 2022두42020-4 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s47] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 부당행위계산 부인의 판단 기준에 관한 법리를 오해하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 법원은 부당행위계산 부인 사유의 증명책임이 과세관청에 있는데(s46) 피고가 낸 증거만으로는 사외협력사 거래단가가 시가라거나 경제적 합리성이 결여되었다고 인정하기 어렵다는 이유로 부인하지 않았다. 규칙에는 증명책임이 없어 '증명 부족'에서 ¬ Denied w를 끌어낼 수 없다. '인정하기 어렵다'는 것은 '시가보다 높지 않다'(¬ Above w)나 '경제적 합리성이 있다'(w.rational)는 판단이 아니어서 전제로 받지 않았다. 하급심 보강: 제1심(원심이 인용)의 인정사실에서 원고가 주식회사 □□(소외 3 회사) 지분 70%를 보유한다는 사실(b105)과 거래 시기(b106)를 더했고, 이로써 특수관계(Related w)는 사실에서 끌어낸다(partial). 그러나 이는 부인 쪽 요건이어서 결론(¬ Denied w)에는 쓰이지 않는다. 제1심도 '경제적 합리성을 결한 것으로 … 보기는 어렵다', '시가에 관한 증명책임을 다하였다고 볼 수도 없다'(b142, b143)고만 하여 증명 부족이 이유인 점은 같다. 설계용역 단가(b118 표: 연도별·설계종류별 소외 3 회사 단가와 사외협력사 단가)는 인정사실이지만 연도와 설계종류에 따라 여러 값이어서 price·comparables 하나로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2016. 2. 12. 대통령령 제26981호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 26981
  /-- [s46] 원문: "원고가 위 회사에 이 사건 설계용역비를 지급한 행위" -/
  f3 : w.form = .borrowing
  /-- [제1심 창원지방법원 2021-01-28 선고 2019구합53448 · b105] 원문: "소외 3 회사는 원고가 지분 70%를 보유하고 있는"
  상급심에서 파기·배척되지 않음: 원심(a17)이 제1심 판결 이유를 인용했다. 쟁점3 부분에 대한 수정은 '피고 통영세무서장이'를 '피고가'로 고치는 자구 수정(a26, a27)뿐이고 전제 사실관계(b104~b118)는 고치지 않았다. 이 사실은 제1심이 '다툼 없는 사실' 등으로 인정한 전제 사실관계(b119)다. 피고의 상고이유는 부당행위계산 부인의 판단 기준에 관한 법리오해였고 대법원은 원심 판단이 정당하다며 상고를 기각했다(s47). -/
  f4 : Tie.investee none 700 ∈ w.tiesFromTaxpayer
  /-- [제1심 창원지방법원 2021-01-28 선고 2019구합53448 · b106] 원문: "원고가 2013년부터 2015년까지 소외 3 회사에 지급한 설계용역비"
  상급심에서 파기·배척되지 않음: 원심(a17)이 제1심 판결 이유를 인용했다. 쟁점3 부분에 대한 수정은 '피고 통영세무서장이'를 '피고가'로 고치는 자구 수정(a26, a27)뿐이고 전제 사실관계(b104~b118)는 고치지 않았다. 이 사실은 제1심이 '다툼 없는 사실' 등으로 인정한 전제 사실관계(b119)다. 피고의 상고이유는 부당행위계산 부인의 판단 기준에 관한 법리오해였고 대법원은 원심 판단이 정당하다며 상고를 기각했다(s47). -/
  f5 : 20130101 ≤ w.actDate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  refine Or.inl ⟨.investee none 700, hf.f4, ?_⟩
  have h5 := hf.f5
  simp only [TieQualifies]
  refine Or.inr ⟨Or.inr ⟨?_, ?_, ?_⟩, Or.inr (Or.inl (by decide))⟩
  · simp [NewDecree, hf.f2]
  · simp [decreeHas, hf.f2]
  · exact Nat.le_trans (by decide) h5

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 26981
    form := .borrowing
    actDate := 20130101
    tiesFromTaxpayer := [.investee none 700] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT52.Cases.C2022Du42020
