import VerifiedJudgeKr.Gift.Scope

/-!
# 증여세 과세대상 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/gift2/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.Scope.Holdout

open Verdict

/-- 96누3272-2 (선고 19970211). 소외 2의 예금이 인출되어 원고들 명의 정기예금 예치 및 기명식수익증권 매입에 사용된 이상 증여로 추정되고, 다른 목적이라는 특별한 사정의 입증은 원고들에게 있다. 그 입증이 없어 증여사실을 인정한 원심을 지지하였다. -/
def «96누3272-2» : Facts := { date := 19970211, gratuitous := some true, specificRule := some false, excluded := some false }

/-- 95누18383-1 (선고 19970320). 원고는 1990. 12.경 토지를 매수하였으나 토지거래허가가 나지 않자 1991. 3. 8. 증여를 원인으로 등기하였다. 실질은 매매로서 그 계약과 등기는 확정적으로 무효이고 원고는 증여에 의하여 재산을 취득한 바 없으므로 증여세 납부의무가 없다. 법률 규정 없이 증여를 의제할 수 없다고 하여 원심을 파기하였다. -/
def «95누18383-1» : Facts := { date := 19910308, gratuitous := some false, civilGift := some false, specificRule := some false }

/-- 96누5032-1 (선고 19970328). 건축비를 분양대금으로 충당하기로 한 공동사업으로 연립주택을 신축하고 공유 보존등기를 하였으나 처분 당시까지 분양·임대가 계속되어 건축비 실제 출자액이 확정되지 않았으므로 증여 여부도 확정되지 않았다. 원고들(미성년 자녀) 명의 부분을 증여로 볼 수 없다고 한 원심을 지지하고, 원고들이 무자력이라는 등 피고 주장을 배척하였다. -/
def «96누5032-1» : Facts := { date := 19970328, specificRule := some false, civilGift := some false }

/-- 97누7493-1 (선고 19970905). 증여세 납세의무자는 수증자이고 증여자의 납부의무는 종된 채무이므로, 시행령 제38조에 따라 증여자가 직접 납부책임을 지는 경우가 아닌 한 증여자의 증여세 대납은 수증자에 대한 새로운 증여이다. 망인이 1991. 12. 21. 원고의 증여세를 대납한 것을 과세대상으로 본 원심을 지지하였다. -/
def «97누7493-1» : Facts := { date := 19911221, gratuitous := some true, specificRule := some false, excluded := some false }

/-- 96누4725-1 (선고 19971128). 원심은 제1부동산 가액 중 위자료 5억 원을 제외한 재산분할 상당액은 구 상속세법 제29조의2 제1항 제1호에 의해 과세대상이라 하였다. 그러나 헌법재판소가 96헌바14로 위 조항 중 재산분할 초과분 과세 부분을 위헌결정하여 당해 사건에 소급효가 미치므로 처분은 법률상 근거 없는 위법한 처분이 되었다고 직권으로 판단하여 원고 패소 부분을 파기하였다. -/
def «96누4725-1» : Facts := { date := 19911209, gratuitous := some false, civilGift := some false, specificRule := some true, specificMet := some false }

/-- 96누4725-2 (선고 19971128). 원심은 5억 원을 위자료로 보아 증여세 부과대상에서 제외하였다. 피고는 위자료 인정이 과다하다고 다투었으나, 그 금액이 재산분할에 해당하더라도 증여세 부과의 법적 근거가 없으므로 피고 상고를 기각하였다. -/
def «96누4725-2» : Facts := { date := 19911209, gratuitous := some false, civilGift := some false, excluded := some true }

/-- 98두2164-1 (선고 19980424). 원고는 1995. 6. 17. 특별조치법에 의해 모 소유 토지에 증여 원인 등기를 하였고 1996. 2. 16. 증여세가 부과되었다. 이후 모자 사이 의제자백 판결로 등기가 말소되었으나, 증여계약이 유효하게 성립하였음에도 담합으로 원인무효인 것처럼 제소한 것으로 보아(입증책임은 과세관청) 처분은 적법하다고 한 원심 결론을 지지하였다. -/
def «98두2164-1» : Facts := { date := 19950617, gratuitous := some true, civilGift := some true, specificRule := some false, excluded := some false }

/-- 98두15177-1 (선고 19981222). 원고는 남편 명의 농지가 자신의 돈으로 매수한 명의신탁재산이라 주장하였으나 입증이 부족하여 특유재산 추정이 번복되지 않았다. 따라서 명의신탁해지 형식을 빌린 등기 시 부부간 증여가 이루어진 것으로 본 원심을 지지하고, 재산분할 법리는 혼인 중 특유재산 변경에는 적용되지 않는다고 하였다. -/
def «98두15177-1» : Facts := { date := 19981222, gratuitous := some true, civilGift := some true, specificRule := some false, excluded := some false }

/-- 97누11263-1 (선고 19990820). 제8조의2 제1항 제1호 단서 괄호 부분은 증여의제 규정이 아니라 과세가액 산입 규정에 불과하고 과세대상은 주식 외 재산의 출연 그 자체이다. 따라서 법 시행 전 출연으로 과세가액 불산입된 재산은 시행 후 20% 초과 소유가 되어도 여전히 불산입된다. 20% 초과 소유 자체를 과세대상으로 본 원심을 파기하였다. -/
def «97누11263-1» : Facts := { date := 19990820, gratuitous := some true, civilGift := some true, specificRule := some false, excluded := some true }

/-- 98두11830-1 (선고 19990921). 원고는 친족으로부터 현저히 저렴한 가액으로 주식을 양수하였다. 증여세와 양도소득세는 별개로 판단하며, 구 상속세법 제29조의3 제3항은 수증자에게 소득세가 부과되는 경우에 관한 것으로 양도인 양도소득세와의 중복배제 규정이 아니므로 양수인 증여세 과세는 적법하다고 하여, 이유설시는 다소 부적절하나 결론이 정당한 원심을 유지하였다. -/
def «98두11830-1» : Facts := { date := 19990921, gratuitous := some true, civilGift := some false, specificRule := some true, specificMet := some true, excluded := some false }

theorem «96누3272-2_ok» : calibrated «96누3272-2» = lawful := by decide
theorem «95누18383-1_ok» : calibrated «95누18383-1» = unlawful := by decide
theorem «96누5032-1_ok» : calibrated «96누5032-1» = unlawful := by decide
theorem «97누7493-1_ok» : calibrated «97누7493-1» = lawful := by decide
theorem «96누4725-1_ok» : calibrated «96누4725-1» = unlawful := by decide
theorem «96누4725-2_ok» : calibrated «96누4725-2» = unlawful := by decide
theorem «98두2164-1_ok» : calibrated «98두2164-1» = lawful := by decide
theorem «98두15177-1_ok» : calibrated «98두15177-1» = lawful := by decide
theorem «97누11263-1_ok» : calibrated «97누11263-1» = unlawful := by decide
theorem «98두11830-1_ok» : calibrated «98두11830-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «96누3272-2_literal» : literal «96누3272-2» = lawful := by decide
theorem «95누18383-1_literal» : literal «95누18383-1» = unlawful := by decide
theorem «96누5032-1_literal» : literal «96누5032-1» = unlawful := by decide
theorem «97누7493-1_literal» : literal «97누7493-1» = lawful := by decide
theorem «96누4725-1_literal» : literal «96누4725-1» = unlawful := by decide
theorem «96누4725-2_literal» : literal «96누4725-2» = unlawful := by decide
theorem «98두2164-1_literal» : literal «98두2164-1» = lawful := by decide
theorem «98두15177-1_literal» : literal «98두15177-1» = lawful := by decide
theorem «97누11263-1_literal» : literal «97누11263-1» = unlawful := by decide
theorem «98두11830-1_literal» : literal «98두11830-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("96누3272-2", «96누3272-2», lawful),
  ("95누18383-1", «95누18383-1», unlawful),
  ("96누5032-1", «96누5032-1», unlawful),
  ("97누7493-1", «97누7493-1», lawful),
  ("96누4725-1", «96누4725-1», unlawful),
  ("96누4725-2", «96누4725-2», unlawful),
  ("98두2164-1", «98두2164-1», lawful),
  ("98두15177-1", «98두15177-1», lawful),
  ("97누11263-1", «97누11263-1», unlawful),
  ("98두11830-1", «98두11830-1», lawful)
]

end VJK.Gift.Scope.Holdout
