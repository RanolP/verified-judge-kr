import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2017-12-28 선고 2017두56827 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-28_2017두56827.md` (sha256 `6b387a0d72929595…`).
원심: 서울고등법원 2017-07-20 선고 2017누30292, precedent-kr `세무/하급심/서울고등법원_2017-07-20_2017누30292.md` (sha256 `46ed4e39ae3ca0c0…`).
제1심: 서울행정법원 2016-12-15 선고 2016구합57700, precedent-kr `세무/하급심/서울행정법원_2016-12-15_2016구합57700.md` (sha256 `2c9a35ba8fe4f107…`).
문장 대장: `docs/cit52/ledger/2017두56827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du56827

namespace I1

/-!
## 쟁점 2017두56827-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s21] 원문: "원고가 소외인에게 실질적으로 이 사건 부동산 취득자금을 대여하였다고 보아 그에 따른 인정이자를 익금에 산입할 수는 없다"

**미증명** (vocab_gap): 법원의 결론은 이 거래가 '금전 대여'가 아니라 '자산(부동산) 제공'이므로 금전 대여를 전제로 한 인정이자를 익금에 산입할 수 없다는 것이다. Form.lending은 금전 대여와 자산·용역 제공을 구분하지 않아 이 결론을 ¬ Denied w로 옮길 수 없다. 법원은 부동산 제공 자체는 시행령 제89조 제1항·제2항·제4항으로 시가와의 차액을 익금산입할 수 있음을 '별론'으로 남겼으므로(s21) 거래 전체에 대한 ¬ Denied w를 판단한 것도 아니다. s35의 '사택 제공'은 업무무관지출(시행령 제50조) 맥락의 판단이고 제88조 제1항 제6호 단서 판단이 아니어서 employeeHousing으로 옮기지 않았다. 무상 기간과 임료(연 1,800만 원, 이후 증액) 기간이 나뉘고 시가 자료가 없어 price도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2014. 2. 21. 대통령령 제25194호로 개정되기 전의 것) 제89조 제2항, 제3항" -/
  f1 : w.decreeBefore = some 25194
  /-- [s18] 원문: "소외인에게 이 사건 부동산을 무상 또는 저가로 제공하여 거주하도록 한 것" -/
  f2 : w.form = .lending
  /-- [s14] 원문: "소외인은 원고의 창립자이자 대주주로서" -/
  f3 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s35] 원문: "법인이 주주인 임원에게 거주용 주택을 무상 또는 유상으로 사용하도록 한 것" -/
  f4 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨.officerOrEmployee, hf.f4, by simp [TieQualifies]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 25194
    form := .lending
    tiesFromTaxpayer := [.shareholder {}, .officerOrEmployee] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨{}, by simp [model, World.base]⟩, by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2017Du56827
