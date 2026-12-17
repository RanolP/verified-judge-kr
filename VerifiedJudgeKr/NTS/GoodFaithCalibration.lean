import VerifiedJudgeKr.NTS.GoodFaith

/-!
# 국세 신의칙·비과세관행·소급과세 보정용 판례 (2000~2014년 선고)

`scripts/nts15/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.GoodFaith.Calibration

open Verdict

/-- 97누11065-1 (선고 20000121). 원심이 소프트웨어 도입에 관하여 과세대상 확인에 어려움이 있어 과세가 누락된 사례가 적지 않았던 것일 뿐 비과세관행이 확립되었다고 볼 수 없다고 판단한 것을 정당하다고 하였다. 판결은 소프트웨어 1건(언로드플러스)의 사용료소득 해당 여부에 관해서만 일부 파기환송하였고 비과세관행 쟁점은 상고기각 부분이다. -/
def «97누11065-1» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 98두2119-1 (선고 20000211). 사업자등록은 단순한 사업사실의 신고이고 등록증 교부·검열은 사실행위에 지나지 않으므로, 피고가 면세용 사업자등록증을 교부하고 수년간 면세사업자로서의 신고를 받은 사실만으로는 과세하지 아니함을 시사하는 언동이나 공적 견해표명이라 할 수 없다며 원심의 신의칙 주장 배척을 유지하였다. -/
def «98두2119-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 98두2119-2 (선고 20000211). 상고심에서 처음 제출된 새로운 주장으로 적법한 상고이유가 아닐 뿐 아니라, 세무신고 안내는 원고가 면세사업자에 해당한다는 점을 전제로 한 일반론적 견해표명에 불과하여 신의칙이 적용될 수 없다고 하였다. -/
def «98두2119-2» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 98두2713-1 (선고 20000818). 원고가 이 사건과 직접 관련 없는 사례를 질의하여 국세청장이 과세처분 이후인 1996. 4. 30. 기술사업용역 면세에 관한 일반적 법규해석을 회신한 것만으로는 이 사건 용역이 면제대상이라는 공적 견해가 표명되었다고 할 수 없다는 원심 판단을 유지하였다. -/
def «98두2713-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2000두5203-1 (선고 20010424). 국세청의 1990. 7. 20.자 예규는 소득세법령상 전속계약금은 기타소득에 해당한다는 일반적인 견해를 표명한 것에 불과하다고 본 원심 판단을 정당하다고 하여 신의칙 주장 배척을 유지하였다. -/
def «2000두5203-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2000두5203-2 (선고 20010424). 1997. 5. 20.자 예규의 제정으로 세법의 해석을 달리하게 된 것이 아니라고 본 원심 판단을 정당하다고 하여 소급과세금지 원칙 위배 주장 배척을 유지하였다. -/
def «2000두5203-2» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 2000두5203-3 (선고 20010424). 전속계약금은 어느 경우에나 기타소득으로만 과세한다는 관행이 일반적으로 성립하였다고 볼 수 없다는 원심 판단을 정당하다고 하였다. -/
def «2000두5203-3» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 99두5412-1 (선고 20010424). 피고가 토지 양도소득이 사업소득에 해당하는 사실을 알지 못하고 양도소득세 등 부과처분을 한 이상 그 처분으로 종합소득세를 부과하지 않겠다는 견해를 공적으로 표명한 것이라 할 수 없어, 그 후 부동산매매업 소득으로 과세한 것이 신의칙 위반이 아니라는 원심 판단을 유지하였다. -/
def «99두5412-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 99두5412-2 (선고 20010424). 양도소득세가 부과되면 어떠한 경우에도 종합소득세가 부과되지 않는다는 관행이 일반적으로 납세자에게 받아들여졌다는 입증이 없어 비과세관행 이론이 적용될 여지가 없다고 하였다. -/
def «99두5412-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2000두2952-1 (선고 20010615). 원심은 재심사유가 있는 경우 재심의 소 제기는 재판청구권의 정당한 행사이고, 원고가 사기 기타 부정한 방법으로 조세포탈을 꾀한다고 인정할 자료가 없는 이상 소송상 주장을 변경한 것만으로 신의칙 위반이 아니라고 하였다. 대법원은 납세의무자에 대한 신의칙 적용은 극히 제한적이어야 한다는 법리에 비추어 피고의 신의칙 주장을 배척한 원심을 정당하다고 하였다. -/
def «2000두2952-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 99두12229-1 (선고 20010629). 원심은 과세관청이 종래 연체료에도 부가가치세를 부과하고 매입세액 공제를 해 왔고 기본통칙·국세청 질의회신도 연체료가 과세표준에 포함된다고 되어 있으며 원고가 매입세액 공제·환급을 받아 온 점 등에 비추어 공적 견해표명, 귀책사유 없음, 신뢰에 따른 부가가치세 가산 지급, 반하는 처분에 의한 불이익을 모두 인정하여 처분이 신의칙 또는 금반언 원칙에 반한다고  -/
def «99두12229-1» : Facts := { doctrine := .authority, publicStatement := some true, noFault := some true, reliance := some true, contrary := some true, harmed := some true }

/-- 2000두406-1 (선고 20010914). 부칙 제2조는 개정법 시행 후 최초로 증여세를 부과할 수 있는 날이 개시되는 것, 즉 제척기간 진행이 시작되는 것부터 적용하는 것으로 진정·부진정 소급입법에 속하지 않고, 부과권은 이미 요건이 완성된 조세채권을 확정하는 권능이므로 제척기간 규정에는 소급과세금지원칙 위배 여부가 문제될 수 없다고 하여 원심을 유지하였다. -/
def «2000두406-1» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 2000두8608-1 (선고 20011109). 소득세 납세의무는 과세기간 종료시에 성립하고 과세기간 도중 법령이 개정되면 종료시 법령에 따르므로, 공포일 이후 최초로 종료하는 과세기간분부터 개정법령을 적용하는 부칙은 소급과세금지 내지 조세법률주의에 위반되지 않는다고 하여 상고이유를 배척하였다. -/
def «2000두8608-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 99두10131-1 (선고 20011127). 국세청장의 1996. 4. 30.자 회신은 기술사업 용역의 부가가치세 면제에 관한 법규의 일반적 해석을 표명한 것일 뿐 이 사건 용역이 면제대상이라는 공적 견해표명이라 할 수 없다는 원심 판단을 정당하다고 하였다. -/
def «99두10131-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2000두1652-1 (선고 20020208). 비과세관행의 존재에 대한 입증책임은 납세자에게 있고, 입증책임 있는 자가 증거 없이 상대방에게 반대증거 제출을 요구하여 상대방이 응하지 않았다고 해서 주장사실이 추정되지 않는다고 하여, 증거가 없다며 원고 주장을 배척한 원심을 유지하였다. -/
def «2000두1652-1» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2000두1652-2 (선고 20020208). 위 기본통칙은 교회나 사찰 자체에 대한 것으로 신도회인 원고에 대한 것이 아니어서 과세관청이 원고와 같은 단체를 법인으로 본다는 공적 견해를 표명한 것으로 볼 수 없다는 원심 판단을 정당하다고 하였다(가산세 정당사유도 부정). -/
def «2000두1652-2» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 99두1861-1 (선고 20020329). 과세협의 자체에 의하더라도 실제 수령금액이 확인되면 그 금액으로 하고 협의사항에 따른 수입금액을 신고하지 않은 자는 세무조사대상자로 처리하도록 되어 있으므로, 실지조사로 누락 수입금액을 확인하여 경정한 처분은 과세협의 내용에 반하지 않아 신의칙 위반이 아니라는 원심을 유지하였다. 과세협의가 기준수입금액 이상 신고하면 세무조사가 전적으로 배제된다는 공적 견해 -/
def «99두1861-1» : Facts := { doctrine := .authority, contrary := some false }

/-- 2000두6237-1 (선고 20020723). 취소판결 확정 후 1년 내 재처분에는 제척기간 적용이 없다고 한 원심을 유지하면서, 과세관청은 납세자에게 유리한 재처분만 할 수 있을 뿐 불리한 재처분을 할 수 없다는 국세행정관행이 존재한다고 볼 수 없다고 하였다. 판결은 원고 2에 대한 부분을 자산합산과세 납세고지 하자를 이유로 파기환송하였고 이 쟁점과는 무관하다. -/
def «2000두6237-1» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2001두11168-1 (선고 20020726). 특별부가세는 양도에 의하여 과세요건이 성립하므로 면세요건 해당 여부는 양도시기를 기준으로 판단하고, 감면 폐지 입법이 그 시행 이후의 양도에만 적용되는 이상 토지 취득시기나 사업시행인가가 그 전이라는 사정만으로 소급입법이라 할 수 없으며, 전문 개정으로 종전 부칙 경과규정도 실효되었다는 원심을 유지하였다. -/
def «2001두11168-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 2001두9370-1 (선고 20020904). 사업자등록은 단순한 사업사실의 신고이고 등록증 교부는 증서 교부행위에 불과하므로, 면세사업자등록증 교부와 수년간 면세사업자로서의 신고 수리만으로는 공적 견해표명이라 할 수 없다며 신의칙 적용을 부정한 원심을 유지하였다(가산세 정당사유도 부정). -/
def «2001두9370-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2001두10066-1 (선고 20020924). 구 국세징수법 시행 중이던 1998. 6. 26. 제1차 결손처분이 행해진 이상 그 취소에도 구법(결손처분 당시 다른 압류할 재산이 있었던 것을 발견한 때에만 취소)을 적용해야 하고, 결손처분 후 새로 취득한 재산(사업소득)을 이유로 개정법을 적용하여 취소하는 것은 조세법령 불소급 원칙이나 엄격해석 원칙에 반하여 위법하다고 하였다. 제2차 결손처분이 있어도 -/
def «2001두10066-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some true, retroactiveApplied := some true }

/-- 2001두1253-1 (선고 20021025). 재무부 발간 '85·'90 간추린 개정세법' 책자의 '다른 내국법인의 주식'·'타 법인주식 취득가액' 표현이나 재무부 소속 공무원의 월간잡지 기고 논문의 같은 취지 문구만으로는 과세관청이 과세하지 아니한다는 공적 견해나 의사를 표시하였다고 인정하기 부족하다는 원심을 유지하였다. -/
def «2001두1253-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2001두1253-2 (선고 20021025). 원고가 든 사정만으로는 세법의 해석 등이 납세자에게 일반적으로 받아들여져 신뢰를 형성하였다고 인정하기에 부족하다며, 처분이 소급과세금지나 신뢰보호 원칙에 어긋나지 않는다는 원심을 정당하다고 하였다. 관행의 존재에 대한 입증책임은 납세자에게 있다. -/
def «2001두1253-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2001두4849-1 (선고 20021108). 의료기관이 직접 제공한 급식이 아니라 구내식당 임차인의 급식 제공에 대하여 과세관청이 부가가치세를 부과하지 않겠다는 공적 견해나 의사를 표시하였다고 볼 증거가 없어 비과세관행을 전제로 한 소급과세 주장은 이유 없다는 원심을 유지하였다. -/
def «2001두4849-1» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 2001두9103-1 (선고 20021126). 원심은 보도자료 발표가 공적 견해표명이고 원고에게 귀책사유가 없다며 처분을 위법하다고 하였으나, 대법원은 '6월 말경 공포·시행할 예정'이라고 밝힌 것만으로 반드시 6월 말경까지 공포·시행하겠다는 공적 견해표명으로 보기 어렵고, 언론은 보도자료 일부만 발췌 보도하였으므로 양도 전에 시행규칙이 실제 공포·시행되었는지 확인하지 않은 원고에게 귀책사유가 있다고  -/
def «2001두9103-1» : Facts := { doctrine := .authority, publicStatement := some false, noFault := some false, reliance := some true }

/-- 2001두4795-1 (선고 20030530). 사업자등록은 단순한 사업사실의 신고이고 등록증 교부는 증서 교부행위에 불과하므로 면세사업자용 사업자등록증 교부만으로는 과세하지 아니함을 시사하는 언동이나 공적 견해표명이라 볼 수 없다는 원심을 유지하였다. -/
def «2001두4795-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2001두4795-2 (선고 20030530). 이 사건 용역은 면세 인적용역에 해당하지 않는 이상 과세관청이 원고를 포함한 유사 용역 제공 사업자들에게 1997년도까지 부가가치세를 부과하지 않았더라도 그 사실만으로 비과세관행이 성립하였다고 볼 수 없다는 원심을 유지하였다. -/
def «2001두4795-2» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 2002두691-1 (선고 20030822). 과세관청이 상속세 부과를 위해 시가 산정이 어렵다며 보충적 평가가액을 적용했더라도, 그 상속재산 양도차익 산정 시에도 그 가액을 취득 당시 실지거래가액으로 적용하겠다는 공적 견해표명으로 볼 수 없다는 원심을 유지하였다. -/
def «2002두691-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2001두10837-1 (선고 20030905). 과세실무상 처분 시까지 공유수면매립공사를 용역의 유상공급으로 보아 부가가치세를 부과한 사례가 다수 있었으므로, 원고가 근거로 제시한 국세청장의 견해표명만으로는 비과세관행이 일반적으로 납세의무자에게 받아들여진 상태로 볼 수 없어 처분이 신의칙 및 소급과세금지원칙에 위배되지 않는다는 원심을 유지하였다. -/
def «2001두10837-1» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2001두403-1 (선고 20030905). 작성요령에 따른 서류 첨부는 관계 법령에 따른 것일 뿐 과세관청이 그에 따라 신고하도록 하는 공적 견해표명을 한 것으로 볼 수 없고, 작성요령의 형식·내용·취지와 원고의 규모·지위 등에 비추어 원고가 위 규정을 정당하다고 신뢰한 데 귀책사유도 있다는 원심을 유지하였다. -/
def «2001두403-1» : Facts := { doctrine := .authority, publicStatement := some false, noFault := some false }

/-- 2001두403-2 (선고 20030905). 원고 주장의 비과세관행을 인정할 증거가 없고, 과세관청이 작성요령에 따라 신고하도록 하는 공적 견해를 표명하였다고 할 수도 없어 비과세관행 위배 주장을 배척한 원심을 유지하였다. -/
def «2001두403-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2001두403-3 (선고 20030905). 피고의 처분은 과세요건 성립 당시에 시행 중이던 법령을 적용한 것이므로 소급과세금지원칙 위배 주장을 배척한 원심을 유지하였다. -/
def «2001두403-3» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 2001두7855-1 (선고 20030905). 과세관청이 이 사건 회사 등 변리사법인의 사업자등록신청을 받아주고 법인세와 원천징수 근로소득세를 납부받았다는 사정만으로 종합소득세를 부과하지 않겠다는 공적 견해표명으로 볼 수 없고, 원고들은 법인 형태의 변리사업무 수행이 법령상 허용되지 않음을 잘 알고 있어 귀책사유도 있다는 원심을 유지하였다. -/
def «2001두7855-1» : Facts := { doctrine := .authority, publicStatement := some false, noFault := some false }

/-- 2001두7855-2 (선고 20030905). 피고들이 처분 시까지 원고들에게 종합소득세를 부과하지 않았다 하더라도 국세기본법 제18조 제3항의 비과세관행이 성립하였다고 볼 수 없다는 원심을 유지하였다. -/
def «2001두7855-2» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 2002두12144-1 (선고 20040213). 원고가 위 공적 견해를 신뢰하여 이 사건 처분대상인 복권판매업을 영위하였다고 볼 수 없고, 신의칙은 과세상 잘못을 시정하는 것까지 금하는 것은 아니라는 원심을 유지하였다. -/
def «2002두12144-1» : Facts := { doctrine := .authority, reliance := some false }

/-- 2002두12144-2 (선고 20040213). 신뢰의 대상이 될 만한 세법의 해석이나 국세행정의 관행이 성립하였다고 볼 수도 없다는 원심 판단을 정당하다고 하였다. -/
def «2002두12144-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2001두10790-1 (선고 20040326). 개정 시행규칙 부칙 제5조는 1991. 12. 31.까지 종전 규정을 적용하고 1992. 1. 1.부터 개정 규정을 적용한다는 것이므로 1992~1993 사업연도 법인세에 개정 규정을 적용한 원심 판단은 정당하다고 보아 원고의 소급과세금지 주장을 배척했다. 원고의 신뢰가 다소 침해되었더라도 공익목적 등을 비교형량하면 헌법상 신뢰보호원칙 위반도 아니라고 했다 -/
def «2001두10790-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 2003두3468-1 (선고 20040514). 원고가 대림동 토지에 관해 증여세를 신고납부하고 증여 원인 등기를 했으며 증액경정 소송에서 명의신탁을 밝히지 않고 증여사실 경위서를 제출했더라도, 그 사정만으로 이 사건 부동산에 대한 증여세 취소소송에서 명의신탁을 주장하는 것이 신의칙·금반언에 위배되지 않는다고 한 원심을 지지했다. -/
def «2003두3468-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 2003두13632-1 (선고 20050127). 처분이 신의칙에 반하려면 과세관청이 먼저 주택복권 위탁발행이 면세라는 공적 견해를 표명하고 주택은행장이 이를 신뢰해 거래징수를 하지 않았어야 하는데, 거래징수를 하지 않은 것이 과세관청 내지 국가의 공적 견해표명을 신뢰한 데 기인했다고 인정할 증거가 없다는 원심을 지지했다. 다만 과세관청조차 과세대상 여부를 판단하지 못했다는 사정으로 가산세는 정당한 사유가 -/
def «2003두13632-1» : Facts := { doctrine := .authority, publicStatement := some false, reliance := some false }

/-- 2004두7634-1 (선고 20050819). 부동산 등기 시 담당공무원으로부터 통상 세율의 등록세 고지서를 교부받은 사유만으로는 중과하지 않겠다는 공적 견해표명으로 볼 수 없어 가산세 부과처분이 신뢰보호원칙에 위배되지 않는다는 원심을 지지했다. -/
def «2004두7634-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2005두6300-1 (선고 20060126). 분식결산 후 과다납부분을 다투는 사정만으로 심한 배신행위라 볼 수 없고 과세관청이 분식결산 신고를 그대로 믿었더라도 보호가치 있는 신뢰가 아니라고 하여, 신의칙 위반이라는 피고 주장을 배척한 원심을 지지했다. -/
def «2005두6300-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 2005두10170-1 (선고 20060414). 분식결산 후 과다납부세액을 다투는 것만으로 심한 배신행위라 할 수 없고 과세관청의 신뢰도 보호가치가 없다고 하여, 신의칙 위반 주장을 배척한 원심을 지지했다. 국세심판원은 신의칙 위반을 이유로 청구를 기각했었다. -/
def «2005두10170-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 2005두2858-1 (선고 20060629). 피고가 관세청장의 사전회시 품목분류결정을 받아 이미 납부한 관세 등을 환급해 주었더라도 그 사정만으로 품목분류 변경결정에 따른 추징처분이 신의칙에 위배되지 않는다는 원심(1심 인용)을 지지했다. 요건별 판단은 판시되지 않았다(관세 사건). -/
def «2005두2858-1» : Facts := { doctrine := .authority, contrary := some true }

/-- 2005두2858-2 (선고 20060629). 일반 납세자에게 이의 없이 받아들여진 해석·관행이어야 하고 단순한 공적 견해표명만으로는 관행이 아니며 입증책임은 납세자에게 있다는 법리 아래, 사전회시 결정과 환급만으로는 비과세관행에 관한 소급과세금지원칙 위배가 아니라는 원심을 지지했다. -/
def «2005두2858-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 2005두50-1 (선고 20060908). 법인세는 사업연도 종료 시 납세의무가 성립하므로 사업연도 진행 중 개정된 법령을 그 사업연도 개시시부터 적용해도 제18조 제2항의 소급과세가 아니고 신의칙 위배도 아니라고 했다. 회계착오로 인한 전기오류수정손익이어서 신뢰보호 필요성도 크지 않다는 원심을 지지했다. 파기환송은 선납금이자 익금 귀속시기(1997 사업연도) 부분에 관한 것이다. -/
def «2005두50-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 2005두2087-1 (선고 20070628). 원고가 소유명의만 등기하고 법인세·부가가치세를 신고·납부하다가 처분이익에 대한 법인세가 부과되자 쟁송단계에서 비로소 명의신탁을 주장했다는 사정만으로 신의칙이나 조세정의에 어긋나지 않는다는 원심을 지지했다. -/
def «2005두2087-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 2007두23255-1 (선고 20080612). 사업자등록증 교부는 등록사실 증명행위, 고유번호 부여는 과세자료 처리 목적에 불과하므로 비과세를 시사하는 언동이나 공적 견해표명이 아니라고 했다. 원고의 예측가능성·법적 안정성 침해 주장을 배척한 원심을 지지했다. -/
def «2007두23255-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2007두23255-2 (선고 20080612). 대법원은 원고 주장을 결국 비과세관행 성립 취지로 보고, 장기간 불과세 사실과 과세하지 않겠다는 의사의 명시적·묵시적 표시가 필요하다는 법리 아래 사업자등록증 교부·고유번호 부여만으로는 부족하다고 하여 원심을 지지했다. 장기간 불과세 요건에 대한 명시적 판단은 없다. -/
def «2007두23255-2» : Facts := { doctrine := .practice, longNonTaxation := some false, intentNotToTax := some false }

/-- 2008두1115-1 (선고 20080612). 원심은 공적 견해표명이 없고 원고가 과세를 알았어도 신축을 포기하지 않았을 것이라며 신의칙 주장을 배척했으나, 대법원은 피고와 상급기관인 내무부장관이 비과세 견해를 구체적·명백히 표명했다고 볼 여지가 충분하고 원고가 이를 신뢰해 2002. 9.경 부동산을 취득했으며 귀책사유도 없다고 보아 파기환송했다. 공적 견해표명은 형식적 권한분장이 아니라 실질로 판단한 -/
def «2008두1115-1» : Facts := { doctrine := .authority, publicStatement := some true, competent := some true, noFault := some true, reliance := some true, contrary := some true }

/-- 2006두14865-1 (선고 20090423). 원고가 임대를 가장해 사업자등록을 하고 건물 취득가액 매입세액 236,180,440원을 환급받은 뒤 폐업 시 자가공급 의제 과세 후에야 명의신탁·통정허위표시를 주장하는 것은 모순된 언동의 경위·비난가능성, 피고 신뢰의 보호가치, 신고납세방식에서 과세관청 조사권의 2차적·보충적 성격 등에 비추어 신의칙에 위배된다고 했다. 원고가 조세회피 목적이 아니고 피고가 -/
def «2006두14865-1» : Facts := { doctrine := .taxpayer, betrayal := some true }

/-- 2007두7741-1 (선고 20091029). 종전 소유자들에 대한 별도합산과세만으로 원고에게 직접 별도합산과세하겠다는 공적 견해를 표명했다고 볼 수 없다는 원심을 지지하고, 원고가 별도합산과세대상이라고 믿고 매수한 것이 아니라 재개발사업 추진을 위해 매수한 것으로 보인다는 점을 보탰다. 다른 토지 잘못 과세 사례로 과세실무관행이 있다고 보기 어렵다는 원심 판단은 조세공평주의 쟁점으로 다뤄졌다(지방세  -/
def «2007두7741-1» : Facts := { doctrine := .authority, publicStatement := some false, reliance := some false }

/-- 2008두2736-1 (선고 20091029). 아파트 보유라는 계속된 사실이 있더라도 양도라는 과세요건이 완성되지 않은 이상 과세요건 완성 시 강화된 개정 법령을 적용해도 조세법령불소급원칙에 반하지 않고, 1년 경과규정(부칙 제3조 제1항)까지 둔 이상 평등권 침해도 아니라는 원심을 지지했다. -/
def «2008두2736-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 2007두5004-1 (선고 20091224). '세액 없음 결정'을 번복해 다시 부과하거나 부과처분을 취소하고 재부과했다는 사정만으로는 납세자가 견해표명을 신뢰하고 그에 따라 어떤 행위를 했다고 보기 어렵다는 원심을 지지했다. 견해표명 해당 여부 자체는 판단하지 않았다. -/
def «2007두5004-1» : Facts := { doctrine := .authority, reliance := some false, contrary := some true }

/-- 2008두15350-1 (선고 20091224). 원심은 과세하지 않겠다는 의사표시가 없다며 배척했으나, 대법원은 20년 이상 부과하지 않으면서 인근 동래구청장의 과세 시도가 이의신청·심사청구에서 취소된 취지에 부응해 비과세를 유지한 것은 묵시적 비과세 의사표시로 볼 수 있어 비과세관행이 성립했다고 볼 여지가 있다고 하여 파기환송했다. 다만 과거 언동을 시정해 장래에 향해 처분하는 것은 신의칙·소급과세금지 -/
def «2008두15350-1» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some true }

/-- 2007두19294-1 (선고 20100415). 국세청이 1983년 이후 예규와 기본통칙으로 상계방식 대가수령에도 영세율을 적용한다는 의사를 대외 표시했고, 원고가 1989년경부터 영세율로 신고해 왔는데도 영세율 적용을 거부한 적이 없어 일반 납세자에게 이의 없이 받아들여진 관행이 되었다는 원심 결론을 지지했다. '외국법인이 지정한 자'에게 제공한 이 사건 거래도 기본통칙 11-26-3이 시행령 취지에  -/
def «2007두19294-1» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some true }

/-- 2007두19447-1 (선고 20100429). 재정경제부장관의 2003. 12. 12. 검토의견은 회신내용과 답변방식에 비추어 외국법인 국내원천소득에 대한 일반론적 견해표명에 불과하므로 신의칙이 적용되지 않는다고 했다. 원심이 신의칙 주장에 대해 판단을 누락했으나 배척될 것이 명백하여 판결에 영향이 없다고 했다(지방세 관련 사건). -/
def «2007두19447-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2009두23419-1 (선고 20100909). 과세관청이 오랜 기간 고급주택 기준인 전용면적 산정에서 발코니 면적을 제외함으로써 이를 포함시키지 않는다는 의사를 묵시적으로 표시했고 일반 납세자에게 이의 없이 받아들여졌으므로 과세관행이 성립했으며, 커튼월 공법 주상복합건축물을 일반 아파트와 달리 취급한 부과처분은 그 관행에 반하여 위법하다는 원심을 지지했다. 원고와 공급자가 관행을 신뢰해 전용면적 164 -/
def «2009두23419-1» : Facts := { doctrine := .practice, reliance := some true, longNonTaxation := some true, intentNotToTax := some true }

/-- 2008두18250-1 (선고 20110513). 1998년경부터 과세관청이 이의 없이 수입신고를 수리해 묵시적 비과세 의사가 표시되어 비과세관행이 성립했고, 그 소멸에는 과세하겠다는 확정적 의사표시가 필요한데 구미세관장의 자료제출 요구(이후 철회)는 이에 해당하지 않고 관세품목분류위원회 결정일인 2005. 7. 28.에 소멸했으므로 그 이전 수입분 부과처분은 비과세관행에 반해 위법하다는 원심을 지지했다( -/
def «2008두18250-1» : Facts := { doctrine := .practice, factsChanged := some false, longNonTaxation := some true, intentNotToTax := some true }

/-- 2008두19659-1 (선고 20110513). 원심은 사전확인통보가 공적 견해표명이고 귀책사유가 없다며 신의칙 위반으로 보았으나, 대법원은 사전확인통보는 통보 당시 사정을 기준으로 한 것이고 이후 국내 기술개발로 기술이 상용화되어(2002. 12. 26. 국립환경연구원 의견) 감면대상 기술에 해당하지 않게 된 뒤의 투자에 대해서까지 견해를 표명한 것이 아니므로 거부처분이 신의칙에 반하지 않는다고 하여  -/
def «2008두19659-1» : Facts := { doctrine := .authority, publicStatement := some true, competent := some true, reliance := some true, contrary := some true, factsChanged := some true }

/-- 2011두13491-1 (선고 20120112). 진공 빌레트는 이 사건 물품과 형태가 전혀 다르고, 담당직원이 실지검사 후 괴로 보아 1%를 적용했다는 증거가 없으며, 수입신고 수리는 사실행위로서 공적 견해표명이 아니고, 원고들은 품목분류 사전심사제도를 이용할 수 있었으므로 귀책사유가 없다고 할 수 없다는 원심을 지지했다(관세 사건). -/
def «2011두13491-1» : Facts := { doctrine := .authority, publicStatement := some false, noFault := some false }

/-- 2011두5940-1 (선고 20131226). 질의에 흡수합병의 경위나 목적(중과 회피)이 드러나지 않았으므로, 회신만으로 중과 회피를 주된 목적으로 한 합병에까지 중과하지 않을 것이라는 정당한 기대를 갖게 하는 신뢰를 부여했다고 볼 수 없다고 하여 원심을 지지했다(지방세 사건). 회신은 '과세권자가 사실관계를 확인하여 판단할 사항'이라고 유보했다. -/
def «2011두5940-1» : Facts := { doctrine := .authority, publicStatement := some false }

/-- 2011두5940-2 (선고 20131226). 회신 내용이 행정자치부 산하 기관 교재나 지방세 종합정보시스템에 수록되었다고 하여 비과세 관행이 존재한다고 볼 수 없고, 단순한 공적 견해표명만으로는 관행이 아니며 입증책임은 납세자에게 있다는 법리로 원심을 지지했다. -/
def «2011두5940-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

theorem «97누11065-1_ok» : calibrated «97누11065-1» = notViolated := by decide
theorem «98두2119-1_ok» : calibrated «98두2119-1» = notViolated := by decide
theorem «98두2119-2_ok» : calibrated «98두2119-2» = notViolated := by decide
theorem «98두2713-1_ok» : calibrated «98두2713-1» = notViolated := by decide
theorem «2000두5203-1_ok» : calibrated «2000두5203-1» = notViolated := by decide
theorem «2000두5203-2_ok» : calibrated «2000두5203-2» = notViolated := by decide
theorem «2000두5203-3_ok» : calibrated «2000두5203-3» = notViolated := by decide
theorem «99두5412-1_ok» : calibrated «99두5412-1» = notViolated := by decide
theorem «99두5412-2_ok» : calibrated «99두5412-2» = notViolated := by decide
theorem «2000두2952-1_ok» : calibrated «2000두2952-1» = notViolated := by decide
theorem «99두12229-1_ok» : calibrated «99두12229-1» = violated := by decide
theorem «2000두406-1_ok» : calibrated «2000두406-1» = notViolated := by decide
theorem «2000두8608-1_ok» : calibrated «2000두8608-1» = notViolated := by decide
theorem «99두10131-1_ok» : calibrated «99두10131-1» = notViolated := by decide
theorem «2000두1652-1_ok» : calibrated «2000두1652-1» = notViolated := by decide
theorem «2000두1652-2_ok» : calibrated «2000두1652-2» = notViolated := by decide
theorem «99두1861-1_ok» : calibrated «99두1861-1» = notViolated := by decide
theorem «2000두6237-1_ok» : calibrated «2000두6237-1» = notViolated := by decide
theorem «2001두11168-1_ok» : calibrated «2001두11168-1» = notViolated := by decide
theorem «2001두9370-1_ok» : calibrated «2001두9370-1» = notViolated := by decide
theorem «2001두10066-1_ok» : calibrated «2001두10066-1» = violated := by decide
theorem «2001두1253-1_ok» : calibrated «2001두1253-1» = notViolated := by decide
theorem «2001두1253-2_ok» : calibrated «2001두1253-2» = notViolated := by decide
theorem «2001두4849-1_ok» : calibrated «2001두4849-1» = notViolated := by decide
theorem «2001두9103-1_ok» : calibrated «2001두9103-1» = notViolated := by decide
theorem «2001두4795-1_ok» : calibrated «2001두4795-1» = notViolated := by decide
theorem «2001두4795-2_ok» : calibrated «2001두4795-2» = notViolated := by decide
theorem «2002두691-1_ok» : calibrated «2002두691-1» = notViolated := by decide
theorem «2001두10837-1_ok» : calibrated «2001두10837-1» = notViolated := by decide
theorem «2001두403-1_ok» : calibrated «2001두403-1» = notViolated := by decide
theorem «2001두403-2_ok» : calibrated «2001두403-2» = notViolated := by decide
theorem «2001두403-3_ok» : calibrated «2001두403-3» = notViolated := by decide
theorem «2001두7855-1_ok» : calibrated «2001두7855-1» = notViolated := by decide
theorem «2001두7855-2_ok» : calibrated «2001두7855-2» = notViolated := by decide
theorem «2002두12144-1_ok» : calibrated «2002두12144-1» = notViolated := by decide
theorem «2002두12144-2_ok» : calibrated «2002두12144-2» = notViolated := by decide
theorem «2001두10790-1_ok» : calibrated «2001두10790-1» = notViolated := by decide
theorem «2003두3468-1_ok» : calibrated «2003두3468-1» = notViolated := by decide
theorem «2003두13632-1_ok» : calibrated «2003두13632-1» = notViolated := by decide
theorem «2004두7634-1_ok» : calibrated «2004두7634-1» = notViolated := by decide
theorem «2005두6300-1_ok» : calibrated «2005두6300-1» = notViolated := by decide
theorem «2005두10170-1_ok» : calibrated «2005두10170-1» = notViolated := by decide
theorem «2005두2858-1_fail» : calibrated «2005두2858-1» ≠ notViolated := by decide
theorem «2005두2858-2_ok» : calibrated «2005두2858-2» = notViolated := by decide
theorem «2005두50-1_ok» : calibrated «2005두50-1» = notViolated := by decide
theorem «2005두2087-1_ok» : calibrated «2005두2087-1» = notViolated := by decide
theorem «2007두23255-1_ok» : calibrated «2007두23255-1» = notViolated := by decide
theorem «2007두23255-2_ok» : calibrated «2007두23255-2» = notViolated := by decide
theorem «2008두1115-1_ok» : calibrated «2008두1115-1» = violated := by decide
theorem «2006두14865-1_ok» : calibrated «2006두14865-1» = violated := by decide
theorem «2007두7741-1_ok» : calibrated «2007두7741-1» = notViolated := by decide
theorem «2008두2736-1_ok» : calibrated «2008두2736-1» = notViolated := by decide
theorem «2007두5004-1_ok» : calibrated «2007두5004-1» = notViolated := by decide
theorem «2008두15350-1_ok» : calibrated «2008두15350-1» = violated := by decide
theorem «2007두19294-1_ok» : calibrated «2007두19294-1» = violated := by decide
theorem «2007두19447-1_ok» : calibrated «2007두19447-1» = notViolated := by decide
theorem «2009두23419-1_ok» : calibrated «2009두23419-1» = violated := by decide
theorem «2008두18250-1_ok» : calibrated «2008두18250-1» = violated := by decide
theorem «2008두19659-1_ok» : calibrated «2008두19659-1» = notViolated := by decide
theorem «2011두13491-1_ok» : calibrated «2011두13491-1» = notViolated := by decide
theorem «2011두5940-1_ok» : calibrated «2011두5940-1» = notViolated := by decide
theorem «2011두5940-2_ok» : calibrated «2011두5940-2» = notViolated := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «97누11065-1_literal_fails» : literal «97누11065-1» ≠ notViolated := by decide
theorem «98두2119-1_literal» : literal «98두2119-1» = notViolated := by decide
theorem «98두2119-2_literal» : literal «98두2119-2» = notViolated := by decide
theorem «98두2713-1_literal» : literal «98두2713-1» = notViolated := by decide
theorem «2000두5203-1_literal» : literal «2000두5203-1» = notViolated := by decide
theorem «2000두5203-2_literal» : literal «2000두5203-2» = notViolated := by decide
theorem «2000두5203-3_literal» : literal «2000두5203-3» = notViolated := by decide
theorem «99두5412-1_literal» : literal «99두5412-1» = notViolated := by decide
theorem «99두5412-2_literal» : literal «99두5412-2» = notViolated := by decide
theorem «2000두2952-1_literal» : literal «2000두2952-1» = notViolated := by decide
theorem «99두12229-1_literal» : literal «99두12229-1» = violated := by decide
theorem «2000두406-1_literal» : literal «2000두406-1» = notViolated := by decide
theorem «2000두8608-1_literal» : literal «2000두8608-1» = notViolated := by decide
theorem «99두10131-1_literal» : literal «99두10131-1» = notViolated := by decide
theorem «2000두1652-1_literal» : literal «2000두1652-1» = notViolated := by decide
theorem «2000두1652-2_literal» : literal «2000두1652-2» = notViolated := by decide
theorem «99두1861-1_literal» : literal «99두1861-1» = notViolated := by decide
theorem «2000두6237-1_literal» : literal «2000두6237-1» = notViolated := by decide
theorem «2001두11168-1_literal» : literal «2001두11168-1» = notViolated := by decide
theorem «2001두9370-1_literal» : literal «2001두9370-1» = notViolated := by decide
theorem «2001두10066-1_literal» : literal «2001두10066-1» = violated := by decide
theorem «2001두1253-1_literal» : literal «2001두1253-1» = notViolated := by decide
theorem «2001두1253-2_literal» : literal «2001두1253-2» = notViolated := by decide
theorem «2001두4849-1_literal_fails» : literal «2001두4849-1» ≠ notViolated := by decide
theorem «2001두9103-1_literal» : literal «2001두9103-1» = notViolated := by decide
theorem «2001두4795-1_literal» : literal «2001두4795-1» = notViolated := by decide
theorem «2001두4795-2_literal_fails» : literal «2001두4795-2» ≠ notViolated := by decide
theorem «2002두691-1_literal» : literal «2002두691-1» = notViolated := by decide
theorem «2001두10837-1_literal» : literal «2001두10837-1» = notViolated := by decide
theorem «2001두403-1_literal» : literal «2001두403-1» = notViolated := by decide
theorem «2001두403-2_literal» : literal «2001두403-2» = notViolated := by decide
theorem «2001두403-3_literal» : literal «2001두403-3» = notViolated := by decide
theorem «2001두7855-1_literal» : literal «2001두7855-1» = notViolated := by decide
theorem «2001두7855-2_literal_fails» : literal «2001두7855-2» ≠ notViolated := by decide
theorem «2002두12144-1_literal_fails» : literal «2002두12144-1» ≠ notViolated := by decide
theorem «2002두12144-2_literal» : literal «2002두12144-2» = notViolated := by decide
theorem «2001두10790-1_literal» : literal «2001두10790-1» = notViolated := by decide
theorem «2003두3468-1_literal» : literal «2003두3468-1» = notViolated := by decide
theorem «2003두13632-1_literal» : literal «2003두13632-1» = notViolated := by decide
theorem «2004두7634-1_literal» : literal «2004두7634-1» = notViolated := by decide
theorem «2005두6300-1_literal» : literal «2005두6300-1» = notViolated := by decide
theorem «2005두10170-1_literal» : literal «2005두10170-1» = notViolated := by decide
theorem «2005두2858-1_literal_fails» : literal «2005두2858-1» ≠ notViolated := by decide
theorem «2005두2858-2_literal» : literal «2005두2858-2» = notViolated := by decide
theorem «2005두50-1_literal» : literal «2005두50-1» = notViolated := by decide
theorem «2005두2087-1_literal» : literal «2005두2087-1» = notViolated := by decide
theorem «2007두23255-1_literal» : literal «2007두23255-1» = notViolated := by decide
theorem «2007두23255-2_literal» : literal «2007두23255-2» = notViolated := by decide
theorem «2008두1115-1_literal» : literal «2008두1115-1» = violated := by decide
theorem «2006두14865-1_literal» : literal «2006두14865-1» = violated := by decide
theorem «2007두7741-1_literal» : literal «2007두7741-1» = notViolated := by decide
theorem «2008두2736-1_literal» : literal «2008두2736-1» = notViolated := by decide
theorem «2007두5004-1_literal_fails» : literal «2007두5004-1» ≠ notViolated := by decide
theorem «2008두15350-1_literal» : literal «2008두15350-1» = violated := by decide
theorem «2007두19294-1_literal» : literal «2007두19294-1» = violated := by decide
theorem «2007두19447-1_literal» : literal «2007두19447-1» = notViolated := by decide
theorem «2009두23419-1_literal» : literal «2009두23419-1» = violated := by decide
theorem «2008두18250-1_literal» : literal «2008두18250-1» = violated := by decide
theorem «2008두19659-1_literal_fails» : literal «2008두19659-1» ≠ notViolated := by decide
theorem «2011두13491-1_literal» : literal «2011두13491-1» = notViolated := by decide
theorem «2011두5940-1_literal» : literal «2011두5940-1» = notViolated := by decide
theorem «2011두5940-2_literal» : literal «2011두5940-2» = notViolated := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("97누11065-1", «97누11065-1», notViolated),
  ("98두2119-1", «98두2119-1», notViolated),
  ("98두2119-2", «98두2119-2», notViolated),
  ("98두2713-1", «98두2713-1», notViolated),
  ("2000두5203-1", «2000두5203-1», notViolated),
  ("2000두5203-2", «2000두5203-2», notViolated),
  ("2000두5203-3", «2000두5203-3», notViolated),
  ("99두5412-1", «99두5412-1», notViolated),
  ("99두5412-2", «99두5412-2», notViolated),
  ("2000두2952-1", «2000두2952-1», notViolated),
  ("99두12229-1", «99두12229-1», violated),
  ("2000두406-1", «2000두406-1», notViolated),
  ("2000두8608-1", «2000두8608-1», notViolated),
  ("99두10131-1", «99두10131-1», notViolated),
  ("2000두1652-1", «2000두1652-1», notViolated),
  ("2000두1652-2", «2000두1652-2», notViolated),
  ("99두1861-1", «99두1861-1», notViolated),
  ("2000두6237-1", «2000두6237-1», notViolated),
  ("2001두11168-1", «2001두11168-1», notViolated),
  ("2001두9370-1", «2001두9370-1», notViolated),
  ("2001두10066-1", «2001두10066-1», violated),
  ("2001두1253-1", «2001두1253-1», notViolated),
  ("2001두1253-2", «2001두1253-2», notViolated),
  ("2001두4849-1", «2001두4849-1», notViolated),
  ("2001두9103-1", «2001두9103-1», notViolated),
  ("2001두4795-1", «2001두4795-1», notViolated),
  ("2001두4795-2", «2001두4795-2», notViolated),
  ("2002두691-1", «2002두691-1», notViolated),
  ("2001두10837-1", «2001두10837-1», notViolated),
  ("2001두403-1", «2001두403-1», notViolated),
  ("2001두403-2", «2001두403-2», notViolated),
  ("2001두403-3", «2001두403-3», notViolated),
  ("2001두7855-1", «2001두7855-1», notViolated),
  ("2001두7855-2", «2001두7855-2», notViolated),
  ("2002두12144-1", «2002두12144-1», notViolated),
  ("2002두12144-2", «2002두12144-2», notViolated),
  ("2001두10790-1", «2001두10790-1», notViolated),
  ("2003두3468-1", «2003두3468-1», notViolated),
  ("2003두13632-1", «2003두13632-1», notViolated),
  ("2004두7634-1", «2004두7634-1», notViolated),
  ("2005두6300-1", «2005두6300-1», notViolated),
  ("2005두10170-1", «2005두10170-1», notViolated),
  ("2005두2858-1", «2005두2858-1», notViolated),
  ("2005두2858-2", «2005두2858-2», notViolated),
  ("2005두50-1", «2005두50-1», notViolated),
  ("2005두2087-1", «2005두2087-1», notViolated),
  ("2007두23255-1", «2007두23255-1», notViolated),
  ("2007두23255-2", «2007두23255-2», notViolated),
  ("2008두1115-1", «2008두1115-1», violated),
  ("2006두14865-1", «2006두14865-1», violated),
  ("2007두7741-1", «2007두7741-1», notViolated),
  ("2008두2736-1", «2008두2736-1», notViolated),
  ("2007두5004-1", «2007두5004-1», notViolated),
  ("2008두15350-1", «2008두15350-1», violated),
  ("2007두19294-1", «2007두19294-1», violated),
  ("2007두19447-1", «2007두19447-1», notViolated),
  ("2009두23419-1", «2009두23419-1», violated),
  ("2008두18250-1", «2008두18250-1», violated),
  ("2008두19659-1", «2008두19659-1», notViolated),
  ("2011두13491-1", «2011두13491-1», notViolated),
  ("2011두5940-1", «2011두5940-1», notViolated),
  ("2011두5940-2", «2011두5940-2», notViolated)
]

end VJK.NTS.GoodFaith.Calibration
