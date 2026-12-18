import VerifiedJudgeKr.VAT.ZeroRate

/-!
# 영세율 보정용 판례 (2000~2014년 선고)

`scripts/vat21/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.ZeroRate.Calibration

open Verdict

/-- 99두9247-1 (선고 20010313). 임가공 목적 원자재 수출·제공만으로는 재화를 사용·소비할 권한의 이전이 수반되지 않아 국내반입조건부인지에 관계없이 영세율 적용대상 과세거래(재화의 공급)가 아니라고 보았다. 다만 결론적으로 가공제품을 제3국 구매자에게 국외 인도한 시점을 공급시기로 영세율 과세표준을 신고한 원고에게 선적일 기준 미신고를 이유로 영세율 과세표준 신고불성실 가산세를 부과한 것은 -/
def «99두9247-1» : Facts := { date := 20010313, category := some .exportGoods, leftCountry := some true }

/-- 2004두8224-1 (선고 20050218). 원고가 의류 등을 보따리상을 통해 일본 거래처로 수출하고 엔화 대금을 외국환은행에서 환전한 사실이 송품장·납품서·외국환신고필증 등으로 확인되므로, 법정 첨부서류를 제출하지 않았더라도 실질과세 원칙상 영세율을 적용해야 한다는 원심을 지지하였다. -/
def «2004두8224-1» : Facts := { date := 20050218, category := some .exportGoods, leftCountry := some true, foreignRecipient := some true, paidInFx := some true, documents := some false }

/-- 2003두9718-3 (선고 20060908). 배합사료 공급은 부가가치세법 제11조 제1항·구 시행령 제26조가 아니라 구 조세감면규제법 제99조 제4호 또는 조세특례제한법 제105조 제5호에 의하여 영세율이 적용되는 거래이므로, 부가가치세법상 영세율 거래임을 전제로 한 영세율 과세표준 신고불성실 가산세는 위법하다는 원심을 지지하였다(피고 상고기각). -/
def «2003두9718-3» : Facts := { date := 20060908, category := some .special, listed := some false }

/-- 2004두12117-1 (선고 20060922). 광고대행사는 원고의 준위탁매매인이고 부가가치세법 제6조 제5항이 유추적용되어 원고가 외국법인 광고주에게 직접 광고용역을 공급한 것으로 본다. 외화 지급의 경제적 효과도 원고에게 귀속되므로 직접 계약이 없어도 법 제11조 제1항 제4호·시행령 제26조 제1항 제1호의 영세율 대상이라는 원심을 지지하였다. -/
def «2004두12117-1» : Facts := { date := 20060922, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true, abroad := some false }

/-- 2005두12718-1 (선고 20070614). 시행령 제26조 제1항 제1호의 '대금을 외국환은행에서 원화로 받는 것'은 엄격히 해석해야 하고, 상계 방식을 영세율 대상으로 본 기본통칙 11-26-4는 법규성이 없고 올바른 해석도 아니므로, 영세율 대상이라고 본 원심을 파기환송하였다. 원심이 과세기간 당시 시행령이 아닌 개정 시행령을 적용한 잘못도 지적하였다. -/
def «2005두12718-1» : Facts := { date := 20070614, category := some .fxEarning, foreignRecipient := some true, paidInFx := some false, listed := some false, abroad := some false }

/-- 2006두1098-5 (선고 20080710). 광고대행사는 원고의 준위탁매매인이므로 제6조 제5항 유추적용에 따라 공급주체는 원고이고, 광고대행사가 외국법인 광고주로부터 외국환은행을 통해 원화로 받은 광고료는 원고가 받은 것으로 보아 영세율 대상이라는 원심을 지지하였다(피고 상고기각). -/
def «2006두1098-5» : Facts := { date := 20080710, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true, abroad := some false }

/-- 2006두9337-1 (선고 20080710). 광고대행사는 준위탁매매인이므로 공급주체는 원고이고 광고대행사가 외국환은행을 통해 원화로 받은 광고료는 원고가 받은 것으로 보아 영세율 대상이다. 전담·종합 광고대행사를 구분한 원심의 이유 설시는 다소 부적절하나 결론은 정당하다고 하였다. -/
def «2006두9337-1» : Facts := { date := 20080710, category := some .fxEarning, foreignRecipient := some true, paidInFx := some true, listed := some true, abroad := some false }

/-- 2007두18093-1 (선고 20091126). 지금이 실제 수출되었는지는 영세율 적용에 영향이 없고 발급 하자만으로 구매승인서가 당연무효가 되지 않으며, 원고가 순환거래 공모나 하자·비수출 사정을 알았거나 알 수 있었다는 증거가 부족하므로 영세율을 적용해야 한다는 원심을 지지하였다. -/
def «2007두18093-1» : Facts := { date := 19990630, category := some .exportGoods, leftCountry := some true }

/-- 2007두19294-1 (선고 20100415). 국세청이 오랫동안 예규·기본통칙으로 상계 방식 거래에도 영세율을 적용해 왔고 원고 신고도 거부하지 않았으며, 기본통칙 11-26-3은 시행령 취지에 부합하므로, 이 사건 거래는 영세율이 적용되어 온 과세관행에 포섭되어 부과처분이 신의칙·새로운 해석에 의한 소급과세금지 원칙에 반하여 위법하다는 원심 결론을 지지하였다. 시행령 요건 충족이 아니라 과세관행 보호 -/
def «2007두19294-1» : Facts := { date := 20100415, category := some .fxEarning, foreignRecipient := some true, paidInFx := some false, abroad := some false }

theorem «99두9247-1_fail» : calibrated «99두9247-1» ≠ notZero := by decide
theorem «2004두8224-1_ok» : calibrated «2004두8224-1» = zero := by decide
theorem «2003두9718-3_ok» : calibrated «2003두9718-3» = zero := by decide
theorem «2004두12117-1_ok» : calibrated «2004두12117-1» = zero := by decide
theorem «2005두12718-1_ok» : calibrated «2005두12718-1» = notZero := by decide
theorem «2006두1098-5_ok» : calibrated «2006두1098-5» = zero := by decide
theorem «2006두9337-1_ok» : calibrated «2006두9337-1» = zero := by decide
theorem «2007두18093-1_ok» : calibrated «2007두18093-1» = zero := by decide
theorem «2007두19294-1_fail» : calibrated «2007두19294-1» ≠ zero := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99두9247-1_literal_fails» : literal «99두9247-1» ≠ notZero := by decide
theorem «2004두8224-1_literal_fails» : literal «2004두8224-1» ≠ zero := by decide
theorem «2003두9718-3_literal» : literal «2003두9718-3» = zero := by decide
theorem «2004두12117-1_literal» : literal «2004두12117-1» = zero := by decide
theorem «2005두12718-1_literal» : literal «2005두12718-1» = notZero := by decide
theorem «2006두1098-5_literal» : literal «2006두1098-5» = zero := by decide
theorem «2006두9337-1_literal» : literal «2006두9337-1» = zero := by decide
theorem «2007두18093-1_literal» : literal «2007두18093-1» = zero := by decide
theorem «2007두19294-1_literal_fails» : literal «2007두19294-1» ≠ zero := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99두9247-1", «99두9247-1», notZero),
  ("2004두8224-1", «2004두8224-1», zero),
  ("2003두9718-3", «2003두9718-3», zero),
  ("2004두12117-1", «2004두12117-1», zero),
  ("2005두12718-1", «2005두12718-1», notZero),
  ("2006두1098-5", «2006두1098-5», zero),
  ("2006두9337-1", «2006두9337-1», zero),
  ("2007두18093-1", «2007두18093-1», zero),
  ("2007두19294-1", «2007두19294-1», zero)
]

end VJK.VAT.ZeroRate.Calibration
