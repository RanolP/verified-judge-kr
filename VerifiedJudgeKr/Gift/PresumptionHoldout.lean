import VerifiedJudgeKr.Gift.Presumption

/-!
# 증여추정(제44조·제45조) hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/gift44/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Presumption.Holdout

open Verdict

/-- 87누95-1 (선고 19870707). 피고는 남편이 1984. 10. 2. 원고(처) 앞으로 소유권이전등기를 하였다는 이유로 제34조 제1항에 따라 증여로 간주해 과세하였다. 원심은 남편 명의 제2보존등기가 실체관계에 부합하지 않는 무효의 이중등기여서 이에 터잡은 원고 명의 이전등기도 효력이 없고, 분양 권리자 명의 변경도 원고가 남편에게 신탁했던 분양명의를 되돌린 것에 불과하여 양도가 없었다 -/
def «87누95-1» : Facts := { date := 19841002, ground := some .spouseTransfer, disposal := some .ordinary, spouseOrLineal := some true, registeredExchange := some false, transferVoid := some true }

/-- 88누7132-1 (선고 19890328). 원심은 소외인들이 원고에게 주식을 양도할 당시 같은 직장에 근무하지 않았고, 같은 직장이었다 해도 친한 관계였다고 인정할 증거가 없다고 하여 제34조 제2항의 특수관계를 전제로 한 과세처분을 위법하다고 하였고, 대법원은 이를 정당하다고 하여 피고의 상고를 기각하였다. 판결문에는 처분의 구체적 구조(원고가 당초 양도자의 배우자등인지, 재양도가 있었는지, 저가 -/
def «88누7132-1» : Facts := { date := 19890328, ground := some .spouseTransfer }

/-- 88누10916-1 (선고 19890912). 원고가 1986. 12. 2. 처 명의로 매매 원인 소유권이전등기를 하였다가 1987. 6. 12. 해제를 원인으로 말소하였고 피고는 1987. 7. 1. 과세하였다. 원심은 매매라도 제34조에 의해 증여로 보므로 처분이 적법하다고 하였으나, 대법원은 부과처분 전에 양도계약이 적법하게 해제되어 말소등기까지 되면 양도는 처음부터 없었던 것이 되어 과세할 수  -/
def «88누10916-1» : Facts := { date := 19861202, ground := some .spouseTransfer, assessDate := some 19870701, disposal := some .ordinary, spouseOrLineal := some true, registeredExchange := some false, transferVoid := some true }

/-- 89누3168-1 (선고 19890912). 원심은 원고가 형과 공동으로 여관을 건축하면서 건축자금을 스스로 마련하였다고 볼 증빙이 있다고 인정하고, 설령 자금출처가 분명하지 않더라도 원고가 제재소·다방 경영, 건물 임대 등 사업을 하며 예금까지 하고 있으므로 아버지로부터 증여받은 것으로 추정할 수 없다고 하였다. 대법원은 이 사실인정과 판단을 모두 정당하다고 하여 피고의 상고를 기각하였다. 금액·취 -/
def «89누3168-1» : Facts := { date := 19890912, ground := some .acquisitionFund, sourceExplained := some true, ownMeans := some true }

/-- 89누7382-1 (선고 19900313). 원고의 남편이 1986. 7. 3. 소외 1에게 매도한 부동산을 원고가 1987. 4. 24. 소외 1로부터 매수하였다. 원심은 두 사람이 1968년 같은 직장에서 7개월간 근무하였고 대여금 채권확보조로 취득했다가 매수가격대로 되판 등기이전 경위에 비추어 친한 사실이 객관적으로 명백한 때에 해당한다고 보았고, 대법원은 이를 정당하다고 하여 원고의 상고를 기 -/
def «89누7382-1» : Facts := { date := 19870424, ground := some .viaRelated, firstTransferDate := some 19860703, disposal := some .ordinary, spouseOrLineal := some true, intermediaryRelated := some true, registeredExchange := some false }

/-- 89누4949-1 (선고 19900327). 원심은 부(소외 1)가 자(원고)에게 한 양도가 유상양도임을 확정하고도 제34조 제1항의 '본다'를 의제로 보고 시행령 제41조 제3항(교환)을 한정적 위임명령으로 보아 처분을 적법하다고 하였다. 대법원은 '본다'는 대가 지급 반증을 배제하지 않고 시행령의 교환 규정은 예시에 불과하므로, 상당한 반대급여를 지급하고 양도된 사실이 명백히 인정되면 증여로 보지 -/
def «89누4949-1» : Facts := { date := 19900327, ground := some .spouseTransfer, disposal := some .ordinary, spouseOrLineal := some true }

/-- 90누738-1 (선고 19900608). 원심은 원고에게 일정한 직업과 소득이 있고 장기간 상당한 금액의 저축실적이 있으므로, 부동산 취득자금 출처를 일일이 밝히지 않는다고 하여 곧바로 남편으로부터 증여받은 것으로 추정할 수 없고 달리 증여의 증거도 없다고 하여 과세처분을 위법하다고 하였다. 대법원은 이를 수긍하고 피고의 상고를 기각하였다. 증여자로 지목된 남편의 재력, 취득일·금액은 판결문에 없 -/
def «90누738-1» : Facts := { date := 19900608, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some true }

/-- 91누6115-1 (선고 19920327). 원심은 원고들(아들 4인)이 각자 건축금액의 1/5 이상을 조달한 내역(토지 수용보상금·매각대금, 장교빌딩 운영수익적립금, 어음할인 차용금, 임대보증금)이 밝혀졌다며 처분을 위법하다고 하였다. 대법원은 원고들은 신축 당시 일정한 직업·수입이 없었고 부친은 부동산을 다수 보유한 재력가이므로 아들들이 신축자금을 제공하였다는 별도의 입증이 없는 한 부친이 단독  -/
def «91누6115-1» : Facts := { date := 19840530, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some true }

/-- 92누10784-1 (선고 19921224). 원심은 부동산은 원래 원고가 자기 자금으로 매수·신축하여 일부 지분을 처에게 명의신탁해 둔 것이고, 1988.6.16. 신탁해지 또는 매매를 원인으로 한 원고 앞 지분이전등기는 명의신탁을 해지하여 소유 명의를 환원한 것에 불과하다고 확정하고, 제34조 제1항의 재산양도에 해당함을 이유로 한 처분을 위법하다고 취소하였다. 대법원은 명의신탁 해지로 명의를 환원 -/
def «92누10784-1» : Facts := { date := 19880616, ground := some .spouseTransfer, disposal := some .ordinary, spouseOrLineal := some true, transferVoid := some true }

/-- 95누10969-1 (선고 19960223). 원심은 부동산 취득자금의 일부인 183,409,000원 중 84,189,000원을 제외한 나머지 자금에 관하여, 원고가 간호사·조산원으로 상당한 소득이 있었고 저축·계·전세보증금·융자금·부동산매각대금 등으로 순차 매입한 사실을 인정한 뒤, 자금출처를 일일이 제시하지 못하거나 주장하는 출처를 신빙할 수 없다는 이유만으로 남편으로부터 증여받았다고 단정할 수 없 -/
def «95누10969-1» : Facts := { date := 19960223, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some true, fundAmount := some 183409000 }

/-- 96누1900-1 (선고 19960510). 원심은 원고가 토지 취득 당시 별다른 직업이 없고 부동산·예금도 보유하지 않았던 반면 남편은 제조업을 영위하고 부동산을 수회 취득하는 등 상당한 재력이 있었다고 인정하고, 매수 약 9개월 전 신용금고에서 대출받은 30,000,000원이 매수자금에 충당되었다고 볼 객관적 금융자료가 없으므로 매수대금은 출처가 불분명하여 남편으로부터 증여받은 것으로 봄이 상당하 -/
def «96누1900-1» : Facts := { date := 19960510, ground := some .acquisitionFund, sourceExplained := some false, ownMeans := some false, donorWealth := some true }

theorem «87누95-1_ok» : calibrated «87누95-1» = unlawful := by decide
theorem «88누7132-1_fail» : calibrated «88누7132-1» ≠ unlawful := by decide
theorem «88누10916-1_ok» : calibrated «88누10916-1» = unlawful := by decide
theorem «89누3168-1_ok» : calibrated «89누3168-1» = unlawful := by decide
theorem «89누7382-1_fail» : calibrated «89누7382-1» ≠ lawful := by decide
theorem «89누4949-1_ok» : calibrated «89누4949-1» = undetermined := by decide
theorem «90누738-1_ok» : calibrated «90누738-1» = unlawful := by decide
theorem «91누6115-1_ok» : calibrated «91누6115-1» = lawful := by decide
theorem «92누10784-1_ok» : calibrated «92누10784-1» = unlawful := by decide
theorem «95누10969-1_ok» : calibrated «95누10969-1» = unlawful := by decide
theorem «96누1900-1_ok» : calibrated «96누1900-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «87누95-1_literal_fails» : literal «87누95-1» ≠ unlawful := by decide
theorem «88누7132-1_literal_fails» : literal «88누7132-1» ≠ unlawful := by decide
theorem «88누10916-1_literal_fails» : literal «88누10916-1» ≠ unlawful := by decide
theorem «89누3168-1_literal_fails» : literal «89누3168-1» ≠ unlawful := by decide
theorem «89누7382-1_literal_fails» : literal «89누7382-1» ≠ lawful := by decide
theorem «89누4949-1_literal» : literal «89누4949-1» = undetermined := by decide
theorem «90누738-1_literal_fails» : literal «90누738-1» ≠ unlawful := by decide
theorem «91누6115-1_literal_fails» : literal «91누6115-1» ≠ lawful := by decide
theorem «92누10784-1_literal_fails» : literal «92누10784-1» ≠ unlawful := by decide
theorem «95누10969-1_literal_fails» : literal «95누10969-1» ≠ unlawful := by decide
theorem «96누1900-1_literal_fails» : literal «96누1900-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("87누95-1", «87누95-1», unlawful),
  ("88누7132-1", «88누7132-1», unlawful),
  ("88누10916-1", «88누10916-1», unlawful),
  ("89누3168-1", «89누3168-1», unlawful),
  ("89누7382-1", «89누7382-1», lawful),
  ("89누4949-1", «89누4949-1», undetermined),
  ("90누738-1", «90누738-1», unlawful),
  ("91누6115-1", «91누6115-1», lawful),
  ("92누10784-1", «92누10784-1», unlawful),
  ("95누10969-1", «95누10969-1», unlawful),
  ("96누1900-1", «96누1900-1», lawful)
]

end VJK.Gift.Presumption.Holdout
