import VerifiedJudgeKr.LocalTax.PropertyTaxpayer

/-!
# 재산세 납세의무자 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/prop107/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.PropertyTaxpayer.Holdout

open Verdict

/-- 81누199-2 (선고 19820323). 구 지방세법 제182조 제1호·제2호는 납기개시일 현재 토지·건축물 과세대장에 등재된 소유자를 납세의무자로 하므로, 임차인이 공장을 신설한 경우에도 공장화된 건물부분과 그 비율의 대지부분에 대해 소유자인 원고들에게 재산세를 중과할 수 있다고 본 원심을 수긍하였다. 쟁점의 중심은 중과세율(제188조 제2항) 적용이며, 납세의무자는 과세대장상 소유자로 전제되었 -/
def «81누199-2» : Facts := { date := 19820323, role := some .registeredOwner, registeredOwner := some true }

/-- 87누878-1 (선고 19871222). 구 지방세법 제182조 제2호는 납기개시일 현재 건축물 과세대장에 등재된 소유자를 납세의무자로 규정한 취지이므로, 납기개시일(1986.5.16.) 당시 과세대장에 등재된 자료가 없는(1986.7.1. 대장 작성) 건물에 대해서는 준공 여부를 따질 필요 없이 건축자에게 재산세를 부과할 수 없다고 하여 처분이 위법하다는 원심을 유지하였다. 당시 법은 사실상 소 -/
def «87누878-1» : Facts := { date := 19860516, role := some .other, registeredOwner := some false }

/-- 92누8163-1 (선고 19930427). 원심은 신탁원부에 위탁자가 공시되어 있으므로 사실상 소유자는 위탁자인 조합원들이라며 부과처분을 취소하였으나, 대법원은 신탁법상 신탁관계가 설정되면 신탁재산은 수탁자에게 귀속되므로 종합토지세는 수탁자를 상대로 부과하여야 하고, 원고 조합(1989.7.31. 신탁 등기)이 사실상 소유자로서 납세의무가 있다며 원심을 파기환송하였다. -/
def «92누8163-1» : Facts := { date := 19930427, role := some .trustee, registeredOwner := some true, actualOwner := some true, trust := some true }

/-- 93누22043-1 (선고 19941111). 제182조 제1항 단서는 양수인이 잔대금을 지급해 사실상 취득한 시점에 권리변동이 생긴 것으로 보는 취지인데, 피분양자의 사실상 잔금지급일은 융자금 대환일(1991.5.29.부터)이므로 과세기준일 현재 잔금이 완납되었다고 볼 수 없어 과세대장상 소유자인 분양회사(원고)가 납세의무를 진다고 한 원심을 수긍하였다. 입주·임대·취득세 자진신고납부만으로 피분양자가 -/
def «93누22043-1» : Facts := { date := 19910501, role := some .seller, registeredOwner := some true, actualOwner := some true, paid := some false }

/-- 94누13831-2 (선고 19950523). 제234조의9의 사실상 소유자가 되는 취득시기는 취득세의 취득시기 규정(시행령 제73조)을 준용하여 유상승계취득의 경우 계약상 잔금지급일로 보므로, 대금을 완불한 원고는 사후 면적 증가분 정산금 지급과 무관하게 잔금지급일인 1991.9.25. 토지를 취득하였다는 원심을 수긍하였다. 과세기준일 자체는 판결문에 명시되지 않았다. -/
def «94누13831-2» : Facts := { date := 19950523, role := some .buyer, actualOwner := some true, paid := some true }

/-- 93누1022-1 (선고 19960418). [전원합의체] '사실상 소유자'란 공부상 등재 여부를 불문하고 실질적인 소유권을 가진 자인데, 시행자는 환지처분 공고일까지 사업 시행을 위해 체비지예정지를 일시 관리하는 지위에 있을 뿐이어서 사실상 소유자가 아니라고 하여, 결론에서 같은 원심을 유지하였다. 반대의견(5인)은 시행자가 사용수익·처분권을 가진 경제적 소유자로서 사실상 소유자라고 보았다. -/
def «93누1022-1» : Facts := { date := 19910601, role := some .other, actualOwner := some false }

/-- 93누1022-2 (선고 19960418). 사용자 과세는 소유권 귀속 자체에 분쟁이 생겨 소송 중이거나 공부상 소유자가 생사불명·행방불명되어 오랫동안 관리되지 않는 토지 등 '소유권의 귀속이 분명하지 아니하여 사실상 소유자를 확인할 수 없는 경우'에 한하는데, 시행자가 처분하지 않고 관리 중이고 환지처분 공고 전인 이 사건 토지는 이에 해당하지 않고 시행자는 일시 관리자에 불과하여 '사용자'도 아니 -/
def «93누1022-2» : Facts := { date := 19910601, role := some .user, actualOwner := some false, ownerUnknown := some false }

/-- 97누4203-1 (선고 19971010). 원심은 밀양향교가 독자적으로 토지를 사용·임대하며 실질적 소유권능을 행사하므로 사실상 소유자는 향교이고 원고재단은 형식적 명의자에 불과하다고 하였으나, 대법원은 향교재산법상 향교재산은 향교재단에 귀속되어 재단이 사용·수익·처분의 실질적 소유권능을 가지므로 사실상 소유자는 향교재단이라며 원심을 파기환송하였다. -/
def «97누4203-1» : Facts := { date := 19971010, role := some .registeredOwner, registeredOwner := some true, actualOwner := some true }

/-- 98두14549-2 (선고 19990907). 사실상 소유자가 되는 취득시기는 시행령 제73조를 준용하며, 매립 원시취득도 같으므로 준공인가 전 사용허가를 받은 경우 그 허가일(1996.5.16.)이 취득시기이다. 따라서 과세기준일(1996.6.1.) 현재 원고는 사실상 소유자로서 납세의무자라는 원심을 수긍하였다. -/
def «98두14549-2» : Facts := { date := 19960601, role := some .other, actualOwner := some true }

/-- 98두13140-1 (선고 19991012). 원심은 원고를 사실상 소유자로 오신할 객관적 사정이 있어 하자가 명백하지 않다며 무효가 아니라고 했으나, 대법원은 소유권 변동 신고나 직권등재·통지 자료가 없어 피고가 원고를 사실상 소유자로 인정한 것이 아니라 소유자로 오인한 것이고, 과세기준일 현재 등기부상 소유자가 원고가 아니므로 하자가 외관상 명백하다며 원심을 파기환송하였다(예비적 청구 부분도 함께  -/
def «98두13140-1» : Facts := { date := 19991012, role := some .other, registeredOwner := some false, reported := some false, actualOwner := some false }

/-- 98두11458-2 (선고 20001208). 제182조 제1항은 원칙적으로 과세대장상 소유자에게, 대금 완납 등 실질적 소유권 변동이 있으면 사실상 소유자에게 과세하는 취지인데, 사해행위취소와 원상회복은 채권자와 수익자 사이에서만 효력이 있고 채무자가 직접 권리를 취득하지 않으므로, 매매계약 취소·등기말소 판결이 1997.4.18. 확정되었더라도(근저당권 때문에 말소등기도 되지 않음) 1997년 과세 -/
def «98두11458-2» : Facts := { date := 19970501, role := some .buyer, registeredOwner := some true, actualOwner := some true }

/-- 99두5580-1 (선고 20010209). 공사 중단 당시 공정(약 90%)에 비추어 아파트는 건축주인 분양회사가 원시취득한 소유이고, 과세기준일 전에 분양대금 정산으로 잔금지급의무가 소멸했음이 입증되어야 수분양자가 제182조 제1항 단서의 사실상 소유자가 될 수 있을 뿐, 회사가 도산해 유명무실하거나 수분양자가 입주·점유하며 권리자 행세를 한다는 사정만으로 제2항의 '소유권 귀속이 분명하지 아니하 -/
def «99두5580-1» : Facts := { date := 20010209, role := some .user, actualOwner := some false, paid := some false, ownerUnknown := some false }

/-- 2002두6361-1 (선고 20031128). 사실상 소유자는 공부상 등재 여부를 불문하고 실질적 소유권을 가진 자이고, 체비지 매수인은 인도 또는 체비지대장 등재 중 하나를 갖추면 물권유사의 사용수익권과 처분권능을 취득한다. 원고가 1996.11.9. 체비지대장 명의를 매수인들로 변경하였고, 잔대금 미지급으로 1998.11.26.경 해제하였으나 매수인들이 원상회복을 거절하여 1999.10.14. 판결 -/
def «2002두6361-1» : Facts := { date := 20031128, role := some .seller, registeredOwner := some false, actualOwner := some false }

theorem «81누199-2_ok» : calibrated «81누199-2» = liable := by decide
theorem «87누878-1_fail» : calibrated «87누878-1» ≠ notLiable := by decide
theorem «92누8163-1_ok» : calibrated «92누8163-1» = liable := by decide
theorem «93누22043-1_ok» : calibrated «93누22043-1» = liable := by decide
theorem «94누13831-2_ok» : calibrated «94누13831-2» = liable := by decide
theorem «93누1022-1_ok» : calibrated «93누1022-1» = notLiable := by decide
theorem «93누1022-2_ok» : calibrated «93누1022-2» = notLiable := by decide
theorem «97누4203-1_ok» : calibrated «97누4203-1» = liable := by decide
theorem «98두14549-2_ok» : calibrated «98두14549-2» = liable := by decide
theorem «98두13140-1_ok» : calibrated «98두13140-1» = notLiable := by decide
theorem «98두11458-2_ok» : calibrated «98두11458-2» = liable := by decide
theorem «99두5580-1_ok» : calibrated «99두5580-1» = notLiable := by decide
theorem «2002두6361-1_ok» : calibrated «2002두6361-1» = notLiable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «81누199-2_literal» : literal «81누199-2» = liable := by decide
theorem «87누878-1_literal_fails» : literal «87누878-1» ≠ notLiable := by decide
theorem «92누8163-1_literal» : literal «92누8163-1» = liable := by decide
theorem «93누22043-1_literal» : literal «93누22043-1» = liable := by decide
theorem «94누13831-2_literal» : literal «94누13831-2» = liable := by decide
theorem «93누1022-1_literal» : literal «93누1022-1» = notLiable := by decide
theorem «93누1022-2_literal» : literal «93누1022-2» = notLiable := by decide
theorem «97누4203-1_literal» : literal «97누4203-1» = liable := by decide
theorem «98두14549-2_literal» : literal «98두14549-2» = liable := by decide
theorem «98두13140-1_literal» : literal «98두13140-1» = notLiable := by decide
theorem «98두11458-2_literal» : literal «98두11458-2» = liable := by decide
theorem «99두5580-1_literal» : literal «99두5580-1» = notLiable := by decide
theorem «2002두6361-1_literal» : literal «2002두6361-1» = notLiable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("81누199-2", «81누199-2», liable),
  ("87누878-1", «87누878-1», notLiable),
  ("92누8163-1", «92누8163-1», liable),
  ("93누22043-1", «93누22043-1», liable),
  ("94누13831-2", «94누13831-2», liable),
  ("93누1022-1", «93누1022-1», notLiable),
  ("93누1022-2", «93누1022-2», notLiable),
  ("97누4203-1", «97누4203-1», liable),
  ("98두14549-2", «98두14549-2», liable),
  ("98두13140-1", «98두13140-1», notLiable),
  ("98두11458-2", «98두11458-2», liable),
  ("99두5580-1", «99두5580-1», notLiable),
  ("2002두6361-1", «2002두6361-1», notLiable)
]

end VJK.LocalTax.PropertyTaxpayer.Holdout
