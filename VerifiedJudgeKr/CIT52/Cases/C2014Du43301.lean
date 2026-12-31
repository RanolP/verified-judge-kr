import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2017-08-29 선고 2014두43301 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-08-29_2014두43301.md` (sha256 `c3501c35fe03341f…`).
원심: 서울고등법원 2014-10-02 선고 2014누48230, precedent-kr `세무/하급심/서울고등법원_2014-10-02_2014누48230.md` (sha256 `dc90ce045445b91e…`).
제1심: 서울행정법원 2014-03-21 선고 2013구합57266, precedent-kr `세무/하급심/서울행정법원_2014-03-21_2013구합57266.md` (sha256 `3f7fbb453886f03f…`).
문장 대장: `docs/cit52/ledger/2014두43301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2014Du43301

namespace I1

/-!
## 쟁점 2014두43301-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s15] 원문: "원고가 소외인에게 실질적으로 이 사건 부동산 취득자금을 대여하였다고 보아 그에 따른 인정이자를 익금에 산입할 수는 없다"

**미증명** (vocab_gap): 법원의 결론은 이 거래가 '금전 대여'가 아니라 '자산(부동산) 제공'이므로 금전 대여를 전제로 한 인정이자 익금산입을 할 수 없다는 것이다. Form.lending은 금전 대여와 자산·용역 제공을 구분하지 않아 이 결론을 ¬ Denied w로 옮길 수 없다. 법원은 부동산 제공 자체는 시행령 제89조 제1항·제2항·제4항으로 시가와의 차액을 익금산입할 수 있음을 '별론'으로 남겼으므로 거래 전체에 대한 ¬ Denied w를 판단한 것도 아니다. s35의 '사택 제공'은 업무무관지출(시행령 제50조) 맥락의 판단이고 제88조 제1항 제6호 단서 판단이 아니어서 employeeHousing으로 옮기지 않았다. 무상 기간과 임료(연 1,800만 원) 기간이 나뉘고 시가 자료가 없어 price도 옮기지 않았다. [하급심 보강] 제1심 인정사실에서 소외인의 지분율(27.06%, b33)을 더했다. 그러나 미증명의 원인은 거래 유형 어휘(금전 대여 대 자산 제공)이고 하급심의 금전 대여 판단(b97)은 대법원이 파기한 부분이어서 쓸 수 없으므로 상태는 그대로다. 부동산 제공의 시가(적정 임료)에 관한 인정사실은 하급심에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2010. 12. 30. 대통령령 제22577호로 개정되기 전의 것) 제88조" -/
  f2 : w.decreeBefore = some 22577
  /-- [s34] 원문: "저가의 임료를 받고 이 사건 부동산을 그의 질병 요양을 위하여 일시적인 주거지로 제공하였다" -/
  f3 : w.form = .lending
  /-- [s12] 원문: "원고의 최대주주인 소외인" -/
  f4 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s35] 원문: "법인이 주주인 임원에게 거주용 주택을 무상 또는 유상으로 사용하도록 한 것" -/
  f5 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [제1심 서울행정법원 2014-03-21 선고 2013구합57266 · b33] 원문: "최대주주인 소외 1(2007. 10. 26. 기준 27.06%의 주식 보유)"
  상급심에서 파기·배척되지 않음: 제1심 인정사실(b29 이하)이고 원심은 제1심 이유를 그대로 인용했다(a10, 고친 부분 a11은 이 문장과 무관). 상고이유와 파기 사유는 거래 유형(금전 대여 대 자산 제공)과 비업무용 부동산 법리였고 지분율은 다투어지지 않았으며, 대법원도 소외인을 '원고의 최대주주'(s12), '대주주'(s16, s34)로 전제했다. -/
  f6 : ∃ h p, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 270 ≤ p ∧ p ≤ 271

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨.officerOrEmployee, hf.f5, by simp [TieQualifies]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22577
    form := .lending
    tiesFromTaxpayer := [.shareholder { permille := some 270 }, .officerOrEmployee] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ⟨{ permille := some 270 }, by simp [model, World.base]⟩, by simp [model, World.base], ⟨{ permille := some 270 }, 270, by simp [model, World.base], rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2014Du43301
