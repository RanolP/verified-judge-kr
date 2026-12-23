import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2024-04-12 선고 2020두54265 (법인세부과처분등취소청구[과세관청이 시가 평가를 위해 실시한 토지 소급 재감정의 적법성이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2020두54265.md` (sha256 `d78df1decd5422e9…`).
문장 대장: `docs/inh60/ledger/2020두54265.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2020Du54265

namespace I1

/-!
## 쟁점 2020두54265-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s18] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 비상장주식의 보충적 평가방법에 따른 순자산가액 계산 시 자산에서 차감하는 부채의 범위 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 쟁점은 비상장주식 보충적 평가방법의 순자산가액을 계산할 때 입회보증금을 현재가치 할인액만 부채로 빼는지(구 시행령 제58조 제2항, 시행규칙 제18조의2)다. 규칙은 법 제61조~제65조의 산식을 옮기지 않고 suppApplied 하나로만 받는데, 법원이 수긍한 것은 산식 가운데 부채 범위 한 가지뿐이고(s16, s18) 같은 주식 평가의 자산(부동산) 평가 부분은 파기환송했으므로(s40) '보충적 평가방법을 법령대로 적용했다'는 판단 전체를 전제로 받을 구절이 없다. 시가를 산정하기 어렵다는 구절도 없다(법인세 부당행위계산 사건이고 시가가 불분명한 경우의 준용은 s21의 법령 설명뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "비상장주식의 보충적 평가방법에 따라 주식의 가치를 평가하여" -/
  f2 : w.asset = .unlistedShare
  /-- [s35] 원문: "보충적 평가방법에 따른 □□□리조트 주식 가치 평가를 위한 순자산가액 계산 시" -/
  f3 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020두54265-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s40] 원문: "과세관청의 재감정 사유의 해석 등에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 원감정가액에 재감정 사유(구 시행령 제49조 제1항 제2호 단서)가 인정되는지를 원심이 심리하지 않았다는 이유로 파기환송했고(s38~s40), 재감정가액이 시가인지에 관한 결론을 내지 않았다. 재감정 사유(기준금액 미달, 원감정가액 부적정)는 규칙에도 옮겨져 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s34] 원문: "2013. 6. 30.을 평가기준일로 하여" -/
  f2 : w.baseDate = 20130630
  /-- [s11] 원문: "목장용지 등 9필지 합계 304,510㎡(이하 ‘이 사건 부동산’이라 한다)" -/
  f3 : w.asset = .land
  /-- [s37] 원문: "피고들은 그에 따른 소급감정가액의 평균액을 이 사건 부동산의 시가로 보아" -/
  f4 : w.method = .market
  /-- [s37] 원문: "주식회사 감정평가법인 대일감정원과 주식회사 가람감정평가법인에 이 사건 부동산에 대한 소급감정을 의뢰하였고" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.appraisers = 2
  /-- [s34] 원문: "주식회사 두요감정평가법인과 주식회사 제일감정평가법인에 이 사건 부동산을 포함한 □□□리조트가 소유한 유형자산에 대한 감정평가를 각각 의뢰하였고" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.appraisers = 2

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20130630
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := none, own := true, appraisers := 2 }]
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, appraisers := 2 }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2020Du54265
