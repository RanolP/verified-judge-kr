import VerifiedJudgeKr.NTS.GoodFaith

/-!
# 국세 신의칙·비과세관행·소급과세 hold-out 판례 (1992~1999년 선고, 규칙 고정 후)

`scripts/nts15/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.GoodFaith.Holdout

open Verdict

/-- 92누114-1 (선고 19921013). 원고가 1975년경 이래 같은 형태의 거래를 장기간 했고 피고가 별도로 문제삼지 않았더라도 피고가 그 거래형태가 부당행위계산이 아니라는 의사표시를 한 것으로 볼 수 없다. 원고가 든 기본통칙·재무부예규는 변제충당의 일반원칙에 관한 것일 뿐 부당행위계산부인에 관한 것이 아니다. 과세처분이 신의칙이나 비과세관행에 위배되지 않는다는 원심 판단을 지지했다. -/
def «92누114-1» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some false }

/-- 92누12919-1 (선고 19930223). 원고가 주택매매에 앞서 피고의 민원상담직원으로부터 아무런 세금이 부과되지 않을 것이라는 말을 들었더라도 피고의 과세처분이 국세기본법 제15조에 위배된다고 할 수 없다는 원심 판단을 법리에 따른 것으로 지지했다. -/
def «92누12919-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 92누12919-2 (선고 19930223). 매매 후 피고가 양도소득세를 비과세하는 것으로 처리한 바 있었음에도 약 5년이 지나 과세처분을 했더라도 국세기본법 제18조 제3항에 위배되지 않는다는 원심 판단을 지지했다. 묵시적 표시가 있으려면 단순한 과세누락과 달리 과세하지 않겠다는 의사표시로 볼 사정이 있어야 한다. -/
def «92누12919-2» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 92누18399-1 (선고 19930511). 원고는 1987.7.23.과 8.23. 지분을 양도했고 피고는 양도 당시 시행되던 규정에 따라 과세했다. 규정 삭제 전에 종결된 과세요건 사실에 종전 법령을 적용한 것은 조세법률주의나 법률불소급 원칙에 위배되지 않는다는 원심 판단을 지지했다. -/
def «92누18399-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some true, retroactiveApplied := some false }

/-- 91누9893-1 (선고 19930525). 원고들이 든 1981~1982년 국세청 예규와 달리 과세관청은 다른 예규들에서 실제 지출금액으로 계산한다고 해석해 왔고 1985.1.10. 종전 예규마저 변경했으므로, 원고 주장과 같은 공적 견해를 표명했다고 볼 수 없다. 신의칙 위배 주장을 배척한 원심 판단을 지지했다. -/
def «91누9893-1» : Facts := { doctrine := .authority, publicStatement := some false, factsChanged := some true }

/-- 91누9893-2 (선고 19930525). 다른 예규가 존재했고 1985.1.10. 종전 예규가 변경되었으므로 원고 주장 해석이 합병계약 체결 당시나 납세의무 성립 당시 일반적으로 받아들여진 세법해석이나 관행이라 할 수 없다. 합병등기일 당시 견해가 변경되었음을 원고들이 자인하므로 변경된 해석을 소급적용한 것도 아니라는 원심 판단을 지지했다. -/
def «91누9893-2» : Facts := { doctrine := .practice, factsChanged := some true, longNonTaxation := some false, retroactiveApplied := some false }

/-- 92누12483-1 (선고 19930608). 원고가 회계장부처리 등의 편의를 위해 실제 매매거래가 있은 것처럼 법인세신고를 했다가 과세관청이 양도가액을 부인하자 쟁송단계에서 비로소 명의신탁 사실을 주장했더라도, 과세처분의 적법성에 대한 입증책임은 과세관청에 있고 과세관청은 실지조사권을 가지는 등 우월적 지위에 있으므로 신의칙 위배가 아니다. 같은 취지의 원심 판단을 지지하고 피고 상고를 기각했다. -/
def «92누12483-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 90누10384-1 (선고 19930727). 국세청장이 원고의 질의에 대해 시설관리료에는 특별부가세가 부과되지 않는다고 회답한 사실은 있으나, 그것만으로는 비과세의 관행이 확립·표명된 것으로 볼 수 없다는 원심 판단을 정당하다고 했다. 의사표시가 납세자의 추상적 질의에 대한 일반론적 견해표명에 불과하면 원칙 적용을 부정해야 한다는 법리를 선언했다. 판결은 신의칙과 비과세관행을 함께 판단했다. -/
def «90누10384-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 90누10384-2 (선고 19930727). 국세청장의 질의회신만으로는 그 과세대상에 관한 비과세의 관행이 확립·표명된 것으로 볼 수 없다는 원심 판단을 지지했다. -/
def «90누10384-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 93누517-1 (선고 19930924). 양도소득세결정결의서에 기재된 사유가 1987.1.26. 개정으로 신설된 조항인 것은 맞으나, 과세관청은 처분의 동일성 범위 내에서 변론종결시까지 처분의 적법성을 뒷받침하는 주장과 자료를 제출할 수 있으므로 원심이 개정 전 규정(1985.5.1. 훈령 제946호) 제72조 제3항 제5호의 투기거래로 인정한 것에 위법이 없다. 원고 상고는 기각했다. -/
def «93누517-1» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false, liabilityBefore := some true }

/-- 93누517-2 (선고 19930924). 원심은 피고가 토지를 원고가 형에게 증여한 것으로 보고 증여세를 부과·징수한 이상 원고에게 양도소득세를 부과하는 것은 선행행위와 모순되어 신의칙·금반언에 위배된다고 보았다. 대법원은 증여세와 양도소득세는 성립요건·시기·납세의무자가 달라 각각 실질에 따라 독립적으로 판단해야 하므로 소유권 귀속에 관해 상반된 입장을 취했다는 이유만으로 신의칙 위반이 아니라며  -/
def «93누517-2» : Facts := { doctrine := .authority, contrary := some true }

/-- 93누6232-1 (선고 19930924). 원심은 원고가 급여액을 허위기장하고 근로소득세를 적게 징수·납부하다가 실지지급액을 필요경비로 공제해 달라는 것은 선행행위와 모순되어 신의칙·금반언에 위배된다고 보았다. 대법원은 과세관청이 실지조사권과 가산세 제재 등 우월적 지위에 있고 합법성 원칙이 강하게 요구되며 수입누락분에 대응하는 필요경비는 공제되어야 하므로 원고 주장이 신의칙에 위배되지 않는다며 원 -/
def «93누6232-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 93누18945-1 (선고 19931228). 피고 소속 공무원이 증여 내용까지 기재된 명세표를 교부하며 과세미달처리되어 상속세신고를 할 필요가 없다고 말해 원고들이 신고하지 않았다. 대법원은 과세관청이 공적 견해를 표시하고 원고들이 귀책사유 없이 이를 신뢰해 신고하지 않은 것이므로, 미신고를 이유로 개정 시행령 제5조에 따라 토지를 평가해 원고들의 이익을 침해하는 것은 신의칙상 허용되지 않는다고 했다 -/
def «93누18945-1» : Facts := { doctrine := .authority, publicStatement := some true, noFault := some true, reliance := some true, contrary := some true, harmed := some true }

/-- 93누20726-1 (선고 19940225). 특별부가세는 토지 양도 자체를 과세요건으로 하므로, 감면범위를 축소한 개정 조세감면규제법이 시행 후 양도분에만 적용되는 이상 취득시기가 입법 전이라는 사정만으로 소급입법이 아니다. 원고가 1983~1985년 매립취득했어도 1990년경 양도한 이상 개정법을 적용해 50%만 감면한 처분이 적법하다는 원심 판단을 지지했다. -/
def «93누20726-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 93누22517-1 (선고 19940322). 과세관청이 면세사업자로 등록시켰다고 하여 면세사업자로 지정해 주는 것은 아니므로, 면세사업자로 등록시켜 놓고 과세처분했다는 것만으로는 위법하다고 할 수 없다고 했다. 다만 원고가 자신이 면세사업자라고 믿을 여지는 있다고 보았다. -/
def «93누22517-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 93누22517-2 (선고 19940322). 1987.12.9.경 국세청장이 동종 인근사업자에게 훈련교육용역이 사업경영상담업에 해당한다고 회신했고, 원고는 사업양수시 이를 신뢰해 면세사업자로 등록하고 부가가치세를 거래징수·신고납부하지 않았다. 이 회시는 공적 견해의 명시적 표명이고 원고에게 귀책사유가 있다고 하기 어려우므로 폐업 후 종전 견해와 반대로 과세한 것은 신의칙 위반이다. 신의칙 위반이 아니 -/
def «93누22517-2» : Facts := { doctrine := .authority, publicStatement := some true, noFault := some true, reliance := some true, contrary := some true }

/-- 93누15588-1 (선고 19941007). 원심은 1990.1.1.자 개별지가를 예정결정기간 종료일 이후 신설된 조사지침 제12조의3에 따라 소급적으로 하향경정해 과세대상이 되게 한 것이 소급과세금지원칙 등에 반한다고 보았다. 대법원은 소급과세금지원칙은 효력발생 전에 종결된 과세요건 사실에 법령을 적용할 수 없다는 취지일 뿐 과세표준 계산의 착오를 나중에 경정하는 것을 제한하지 않으므로 소급과세와  -/
def «93누15588-1» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 93누15588-2 (선고 19941007). 원심은 신의칙·신뢰보호원칙 위반도 인정했으나, 대법원은 조사지침 제12조의3에 근거해 위법한 당초 개별지가결정을 취소하고 새 개별지가를 결정한 것을 들어 신의칙 또는 신뢰보호원칙에 어긋난다고 할 수 없다고 하여 원심을 파기환송했다. 요건별 판단은 설시하지 않았다. -/
def «93누15588-2» : Facts := { doctrine := .authority, contrary := some true }

/-- 94누4523-1 (선고 19941028). 원고의 자진신고에 따라 피고가 양도소득세로 결정하는 처분을 했더라도, 당시 피고가 그 거래들이 사업활동의 일환임을 알면서 처분한 것이 아닌 이상 종합소득세를 부과하지 않겠다는 공적 견해표명이 아니다. 그 후 전후 거래를 참작해 부동산매매업 소득으로 과세한 것은 신의칙 위반이 아니고 과세관행이나 형평과세 원칙에도 어긋나지 않는다며 원심을 지지했다. -/
def «94누4523-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 94누11347-1 (선고 19941222). 피고는 종중소유농지 자경에 관한 기본통칙이 양도 후인 1992.7.25. 개정된 것이어서 이 사건에 적용할 수 없다고 주장했다. 대법원은 기본통칙은 과세관청 내부의 해석·집행기준을 시달한 행정규칙에 불과해 법원이 세법 해석의 자료로 쓸 수 있고, 제정 전 사안에 이를 참작해도 잘못이 아니라며 피고 상고를 기각했다(납세자 승소 유지). -/
def «94누11347-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some true, retroactiveApplied := some true }

/-- 94누11750-1 (선고 19950203). 신의칙과 비과세관행의 일반 법리를 설시한 뒤, 관계증거와 기록에 비추어 이 사건 음반전집에 대해 비과세관행이 성립했다고 볼 수 없다는 원심 판단을 정당하다고 했다. 구체적 요건별 사실 판단은 설시하지 않았다. -/
def «94누11750-1» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 94누6871-1 (선고 19950324). 제66조의3은 부칙상 시행 후 최초로 양도하는 것부터 적용되므로, 원고가 그 신설 전에 대지를 취득했더라도 시행 후인 1990.11.21. 양도한 이상 위 규정이 적용되고 처분은 적법하다. 원심이 이 주장에 대한 판단을 누락했으나 주장이 배척될 것이 명백해 판결 결과에 영향이 없다고 했다. -/
def «94누6871-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 94누6574-1 (선고 19950421). 부산세관 분석실장의 1989.12.13. 분석회보는 내부적인 것이고, 관세청장의 1991.6.1. 통보는 관계기관에 관세율표 분류를 알린 것이며, 1991.8~9월경 세관장이 일부 원고에게 한 통보도 특별소비세 과세대상이 아니라는 것이 아니라 관세율표 제58류에 해당한다는 내용에 불과하다. 따라서 비과세 견해가 대외적으로 확립·표명되었다고 볼 수 없다는 원 -/
def «94누6574-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 94누6574-2 (선고 19950421). 피고들이 수년간 원고들이 수입한 이 사건 물품에 특별소비세를 부과하지 않았다는 사실만으로는 비과세관행이 대외적으로 확립·표명된 것으로 볼 수 없다는 원심 판단을 정당하다고 했다. -/
def «94누6574-2» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some false }

/-- 94누12159-1 (선고 19950616). 원심은 세무공무원이 아닌 총무과 소속 공무원의 견해표명이어서 공적 견해표명이 아니라며 신의칙 위반 주장을 배척했다. 대법원은 공적 견해표명 여부는 형식적 권한분장이 아니라 담당자의 지위·임무, 언동의 경위, 신뢰가능성에 비추어 실질로 판단해야 하고, 구청장이 취득세 부과징수권을 위임받은 과세관청이며 면제약속을 결재했고 직원의 언동도 구청장 지시에 의한 것이 -/
def «94누12159-1» : Facts := { doctrine := .authority, publicStatement := some true, competent := some true, noFault := some true, reliance := some true, contrary := some true }

/-- 94누3629-1 (선고 19950728). 국세청장은 1983.11.25. 및 1990.9.4. 수증익에 해당하지 않는다고 해석했다가 1992.2.20. 다른 해석을 했고, 원심은 1989 사업연도에 새 해석을 적용한 처분이 제18조 제3항 위반이라고 보았다. 대법원은 제18조 제3항은 해석·관행 변경만으로 적용되지 않고 납세자가 이를 신뢰해 행위·계산을 하고 경제적 불이익이 발생해야 하는데, 원고 -/
def «94누3629-1» : Facts := { doctrine := .practice, publicStatement := some true, reliance := some false, contrary := some true, liabilityBefore := some true, retroactiveApplied := some true }

/-- 94누14308-1 (선고 19950811). 원고의 모가 1991.7.경 원고를 대신해 납부한 증여세액 상당금에 대한 증여세 부과 여부는 그 무렵의 법령·처리지침에 따라야 하고 부동산 증여시나 연부연납 허가신청시의 법령·해석에 따를 것이 아니라는 원심을 지지했다. 증여자 대납 증여세에 과세하지 않는다는 예규를 믿고 연부연납을 했다는 주장은 법규나 해석이 바뀌지 않을 것으로 믿었다가 불이익을 입었다는  -/
def «94누14308-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 95누7376-1 (선고 19950929). 원고는 법률상 자격 없이 토목설계용역을 공급해 면세대상이 아닌데도 면세사업자용 사업자등록을 신청해 등록증을 교부받았다. 신청에 따른 등록증 교부만으로는 공적 견해표명이 아니고, 원고가 면세사업자라고 신뢰했더라도 귀책사유가 없다고 할 수 없으므로 신의칙 위반이 아니라는 원심 판단을 결론에서 정당하다고 했다. -/
def «95누7376-1» : Facts := { doctrine := .authority, publicStatement := some false, noFault := some false, contrary := some true }

/-- 95누9815-1 (선고 19951012). 피고가 면세사업자용 사업자등록증을 교부하고 수차 검열한 사실만으로는 부과처분이 신의성실의 원칙에 위배된다고 볼 수 없다고 한 원심 판단을 정당하다고 보았다. -/
def «95누9815-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 95누9815-2 (선고 19951012). 사업개시 이후 부가가치세를 과세하지 아니하였다는 사정만으로는 비과세관행이 성립하였다고 볼 수 없다고 한 원심 판단을 정당하다고 보았다. 과세할 수 있음을 알면서도 과세하지 않는다는 의사 표시가 인정되지 않았다. -/
def «95누9815-2» : Facts := { doctrine := .practice, intentNotToTax := some false }

/-- 94누14025-1 (선고 19951107). 상고심에서 처음 제기된 새로운 주장이라 적법한 상고이유가 아니라고 하면서, 나아가 피고가 거래가 사업활동의 일환임을 알면서 양도소득세 결정을 한 것이 아닌 이상 종합소득세를 부과하지 않겠다는 공적 견해표명이 아니므로 신의칙 위배가 아니라고 판단하였다. 소득세법 제127조에 따른 경정이 법적 안정성을 해하지도 않는다고 보았다. -/
def «94누14025-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 95누10525-1 (선고 19951107). 부득이한 사정으로 부동산을 명의신탁함에 따라 변칙적 회계처리와 세무신고를 하였더라도 그 사정만으로 취소소송에서 다른 주장을 하는 것이 신의칙 또는 금반언의 원칙상 허용될 수 없다고 할 수 없다고 하여 피고의 상고를 배척하였다. -/
def «95누10525-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 95누10181-1 (선고 19951114). 국세청장의 1988. 5. 18.자 회신은 부득이한 사유 여부를 소관 세무서장이 사실조사하여 판단한다는 일반론적 견해표명에 불과하여 이 사건 양도가 비과세 대상이라는 공적 견해표명으로 볼 수 없다고 한 원심을 지지하였다. 원고는 회신에 따라 감면신청서를 첨부해 예정신고하였고 피고가 감면 예정결정을 하였으나, 감사원 지적 후 경정하였다. -/
def «95누10181-1» : Facts := { doctrine := .authority, publicStatement := some false, competent := some true, reliance := some true, contrary := some true }

/-- 95누10181-2 (선고 19951114). 과세관청이 부득이한 사유로 휴업한 상태의 공장 양도에 양도소득세를 면제하여 왔고 국세청장 회신으로 그 관행을 명백히 했다는 점은 증거가 없어, 비과세 관행이 성립되었다고 볼 수 없다고 한 원심을 지지하였다. -/
def «95누10181-2» : Facts := { doctrine := .practice, longNonTaxation := some false, intentNotToTax := some false }

/-- 95누13746-1 (선고 19960123). 원심은 과세관청인 강원도지사나 피고가 비과세를 공언한 바 없다며 신의칙 주장을 배척하였으나, 대법원은 내무부장관·시도지사가 감면조례 제정을 지시하여 승인 의사를 미리 표명한 것이라면 보건사회부장관의 비과세 견해표명을 당해 과세관청의 것과 마찬가지로 볼 여지가 충분하고 재산세할 교육세도 그 취지에 포함된다고 보아, 심리미진·법리오해를 이유로 파기환송하였다.  -/
def «95누13746-1» : Facts := { doctrine := .authority, publicStatement := some true, competent := some true, contrary := some true }

/-- 95누15575-1 (선고 19960126). 피고가 원고에게 면세사업자용 사업자등록증을 교부하고 사업개시 이래 부가가치세를 과세하지 아니하였다는 사정만으로는 비과세관행이 성립되었다고 볼 수 없다고 한 원심을 정당하다고 보았다. -/
def «95누15575-1» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some false }

/-- 95누15261-1 (선고 19960322). 원고들이 공유 상태 상속을 전제로 대지 전체 개별공시지가로 평가해 신고하였더라도 처분 후 특정 부분을 상속하였다고 주장하는 것이 신의칙에 반한다고 볼 수 없다고 하여 피고의 상고를 기각하였다. -/
def «95누15261-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 94누11958-1 (선고 19960628). 서울특별시장이 건축허가 제한 대상이라며 건축허가 신청서를 반려하여 건축행위를 금지하여 놓고 조세 부과 시 건축중이 아니라는 이유로 중과세율을 적용하는 것은 금반언 내지 신의성실의 원칙에 위배되므로 해당 토지 부분을 건축중인 건물의 부속토지로 보아 별도합산과세함이 상당하다고 한 원심을 수긍하였다. 전형적인 공적 견해표명 요건 심사는 설시되지 않았다. -/
def «94누11958-1» : Facts := { doctrine := .authority, reliance := some true, contrary := some true, harmed := some true }

/-- 95누13067-1 (선고 19960709). 법인세 납세의무는 사업연도 종료시에 성립하므로 사업연도(1989. 11. 1.~1990. 10. 31.) 진행 중인 1990. 4. 4. 개정·시행된 시행규칙 제18조 제3항 제11호를 적용한 것은 국세기본법 제18조 제2항의 소급과세나 신의칙 위배가 아니라고 한 원심을 지지하였다. 원심판결은 지급이자 손금불산입 규정 적용 오류(제5점)를 이유로 파기환송되 -/
def «95누13067-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 95누13739-1 (선고 19960910). 납부통지서가 송달되지 않은 종전 납부고지처분은 당연 무효이므로 국세심판절차 진행 중이라도 과세관청은 종전 처분 내용에 구애받지 않고 새로운 납부고지처분을 할 수 있고, 이것이 신의성실의 원칙에 위반되지 않는다고 판단하였다. -/
def «95누13739-1» : Facts := { doctrine := .authority, contrary := some true }

/-- 95누7239-1 (선고 19960910). 피상속인이 부동산을 회사에 매도한 것처럼 매매계약서를 제출하고 회계처리하였다가 쟁송에서 명의신탁이라고 주장하더라도, 입증책임이 과세관청에 있고 과세관청이 우월적 지위에 있으며 조세법률관계에서 합법성의 원칙이 강하게 요구되는 점에 비추어 신의칙 위배가 아니라고 하여 피고 상고를 배척하였다. 신의칙 위반은 직권판단 사항이라고 덧붙였다. -/
def «95누7239-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 96누9423-1 (선고 19961029). 증여세·방위세 대납일인 1991. 12. 30. 당시의 법령과 해석에 의하여 증여 해당 여부를 결정하여야 하고 그에 의하면 증여에 해당하므로 부과처분이 소급과세금지 원칙에 위배되지 않는다고 한 원심을 지지하였다. -/
def «96누9423-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 95누18383-1 (선고 19970320). 원심은 원고가 스스로 증여 등기를 하고 증여가 아니라고 다투는 것은 신의칙·금반언에 위배된다고 하였으나, 다수의견은 실질과 다른 등기 후 실질을 주장하는 것을 모순 행태라 하기 어렵고 심한 배신행위도 아니며 등기원인에 대한 과세관청의 신뢰도 보호가치가 없고 원상복구 여부는 고려대상이 아니라고 하여 원심을 파기환송하였다. 별개의견(소권 남용)과 반대의견 4인 -/
def «95누18383-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 97누4968-1 (선고 19970613). 원고가 오락실 공동사업자로 사업자등록을 하고 1991년 귀속 종합소득세를 신고납부하였다가 누락수입 과세에 대한 소송에서 1991. 7. 1.부터 실질적 공동사업자가 아니라고 주장하더라도, 입증책임이 과세관청에 있고 과세관청이 우월적 지위에 있다는 점에서 신의칙 위배가 아니라고 한 원심을 지지하였다. -/
def «97누4968-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

/-- 96누17486-1 (선고 19970711). 내무부장관의 1990. 5. 28. 유권해석, 1992. 12. 8.자 지침, 내무부 도세 담당직원의 '종전 지침에 따라 처리한다'는 답변은 시행령 제74조 제2항(등록하는 차량·중기의 이중과세 방지)에 관한 것으로, 등록대상이 아닌 철도차량의 시설대여에까지 시설대여회사에 취득세를 부과하지 않겠다는 공적 의사표명으로 볼 수 없다고 한 원심을 지지하였다. -/
def «96누17486-1» : Facts := { doctrine := .authority, publicStatement := some false, contrary := some true }

/-- 96누17486-2 (선고 19970711). 등록대상이 아닌 차량의 시설대여에 관하여 금융리스이면 시설대여회사에 취득세를 부과하지 않는 비과세 관행이 성립되어 있었다고 볼 수 없으므로 부과처분이 소급과세금지 규정에 위배되지 않는다고 한 원심을 지지하였다. -/
def «96누17486-2» : Facts := { doctrine := .practice, longNonTaxation := some false, intentNotToTax := some false }

/-- 97누553-1 (선고 19970711). 포항시장이 토지거래계약허가를 하였다 하여 토지초과이득세를 부과하지 않겠다는 과세관청의 공적인 견해표명이 있었다고 볼 수 없다고 한 원심을 지지하였다. 원심판결은 헌법불합치결정에 따른 개정 토지초과이득세법 제26조 제2항을 적용하지 않은 잘못을 이유로 직권 파기환송되었다. -/
def «97누553-1» : Facts := { doctrine := .authority, publicStatement := some false, competent := some false }

/-- 97누7493-1 (선고 19970905). 대납일인 1991. 12. 21. 당시의 법령과 해석에 의하여 증여 해당 여부를 결정하여야 하고 그에 따르면 새로운 증여에 해당하므로 소급과세금지 원칙에 위배되지 않는다고 한 원심을 지지하였다. -/
def «97누7493-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 96누11495-1 (선고 19971128). 울산지방해운항만청장이 과세관청(피고)이나 경상남도지사와 동의·협의 없이 수출입업체에 지역개발세 부담이 없다는 안내공문을 발송하였더라도 과세관청의 견해표명이 있었다거나 그와 마찬가지로 볼 수 없다고 한 원심을 지지하였다. -/
def «96누11495-1» : Facts := { doctrine := .authority, publicStatement := some false, competent := some false, contrary := some true }

/-- 97누18097-1 (선고 19980626). 새로운 유권해석에 의한 과세가 소급과세로서 신의칙상 금지되려면 납세자가 종전 유권해석을 신뢰하여 어떠한 행위나 계산을 하였어야 하는데, 원고가 내무부 유권해석 때문에 수사기관에 제출한 매매계약서가 기타 증서에 해당하지 않는다고 잘못 믿고 제출하였다고 볼 수 없다고 하여 원심을 지지하였다. -/
def «97누18097-1» : Facts := { doctrine := .practice, reliance := some false }

/-- 97누18097-2 (선고 19980626). 과세시가표준액 이상으로 취득가액을 신고하면 실지거래가액이 밝혀져도 신고가액대로 과세할 뿐 추징하지 않는다는 과세관행이 있음을 인정할 아무런 증거가 없다고 한 원심을 정당하다고 보았다. -/
def «97누18097-2» : Facts := { doctrine := .practice, longNonTaxation := some false }

/-- 97누13115-1 (선고 19980821). 피고가 1989. 이후 부과처분 이전까지 원고가 전달매체만의 가격으로 수입신고한 데 대하여 아무런 조치를 취하지 않았다는 사정만으로는 부과처분이 신의성실의 원칙에 위배되거나 비과세 관행에 저촉된다고 볼 수 없다고 한 원심을 지지하였다. 원심판결 중 원고 패소 부분은 로열티의 과세가격 포함 문제로 파기환송되었다. -/
def «97누13115-1» : Facts := { doctrine := .practice, longNonTaxation := some true, intentNotToTax := some false }

/-- 97누6476-1 (선고 19981223). 신설 규정은 부칙 제2조에 따라 개정법 시행일인 1991. 1. 1. 이후 최초로 개시하는 사업연도분부터 적용되므로 소급입법에 의한 재산권 침해라 할 수 없다고 하였다(과세 대상은 1992~1994 사업연도). 원심판결은 조림명령 이행용 임야 부분 심리미진을 이유로 파기환송되었다. -/
def «97누6476-1» : Facts := { doctrine := .retroactivity, liabilityBefore := some false, retroactiveApplied := some false }

/-- 98두7060-1 (선고 19990903). 부칙은 시행 후 최초로 증여세를 부과할 수 있는 날이 개시되는 것부터 적용하는 것으로 진정·부진정 소급입법이 아니고, 소급과세금지 원칙은 과세요건에 관한 것이어서 부과권 제척기간 규정에 대하여는 그 위배 여부가 문제될 수 없다고 하였다. -/
def «98두7060-1» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 98두2669-1 (선고 19991026). 개별공시지가가 명백한 잘못으로 경정결정·공고되면 경정된 공시지가가 공시기준일에 소급하여 효력을 발생하므로, 이를 적용한 과세처분은 납세자의 신뢰를 저버리거나 소급과세로서 조세법률주의에 어긋나는 것이 아니라고 한 원심을 지지하였다. -/
def «98두2669-1» : Facts := { doctrine := .retroactivity, retroactiveApplied := some false }

/-- 98두17968-1 (선고 19991126). 관할 없는 세무서장은 관할을 조사할 의무가 있으므로 그 의무를 다하지 않은 과세관청에 대하여 부과처분 후 관할위반을 뒤늦게 다투는 것만으로 심한 배신행위라 할 수 없고, 주민등록표등본 등을 확인하지 않고 신고에만 의지한 과세관청의 신뢰도 보호가치가 없다고 하여, 피고의 신의칙 주장을 배척한 원심을 지지하였다. -/
def «98두17968-1» : Facts := { doctrine := .taxpayer, betrayal := some false }

theorem «92누114-1_ok» : calibrated «92누114-1» = notViolated := by decide
theorem «92누12919-1_ok» : calibrated «92누12919-1» = notViolated := by decide
theorem «92누12919-2_ok» : calibrated «92누12919-2» = notViolated := by decide
theorem «92누18399-1_ok» : calibrated «92누18399-1» = notViolated := by decide
theorem «91누9893-1_ok» : calibrated «91누9893-1» = notViolated := by decide
theorem «91누9893-2_ok» : calibrated «91누9893-2» = notViolated := by decide
theorem «92누12483-1_ok» : calibrated «92누12483-1» = notViolated := by decide
theorem «90누10384-1_ok» : calibrated «90누10384-1» = notViolated := by decide
theorem «90누10384-2_ok» : calibrated «90누10384-2» = notViolated := by decide
theorem «93누517-1_ok» : calibrated «93누517-1» = notViolated := by decide
theorem «93누517-2_fail» : calibrated «93누517-2» ≠ notViolated := by decide
theorem «93누6232-1_ok» : calibrated «93누6232-1» = notViolated := by decide
theorem «93누18945-1_ok» : calibrated «93누18945-1» = violated := by decide
theorem «93누20726-1_ok» : calibrated «93누20726-1» = notViolated := by decide
theorem «93누22517-1_ok» : calibrated «93누22517-1» = notViolated := by decide
theorem «93누22517-2_ok» : calibrated «93누22517-2» = violated := by decide
theorem «93누15588-1_ok» : calibrated «93누15588-1» = notViolated := by decide
theorem «93누15588-2_fail» : calibrated «93누15588-2» ≠ notViolated := by decide
theorem «94누4523-1_ok» : calibrated «94누4523-1» = notViolated := by decide
theorem «94누11347-1_fail» : calibrated «94누11347-1» ≠ notViolated := by decide
theorem «94누11750-1_ok» : calibrated «94누11750-1» = notViolated := by decide
theorem «94누6871-1_ok» : calibrated «94누6871-1» = notViolated := by decide
theorem «94누6574-1_ok» : calibrated «94누6574-1» = notViolated := by decide
theorem «94누6574-2_ok» : calibrated «94누6574-2» = notViolated := by decide
theorem «94누12159-1_ok» : calibrated «94누12159-1» = violated := by decide
theorem «94누3629-1_fail» : calibrated «94누3629-1» ≠ notViolated := by decide
theorem «94누14308-1_ok» : calibrated «94누14308-1» = notViolated := by decide
theorem «95누7376-1_ok» : calibrated «95누7376-1» = notViolated := by decide
theorem «95누9815-1_ok» : calibrated «95누9815-1» = notViolated := by decide
theorem «95누9815-2_ok» : calibrated «95누9815-2» = notViolated := by decide
theorem «94누14025-1_ok» : calibrated «94누14025-1» = notViolated := by decide
theorem «95누10525-1_ok» : calibrated «95누10525-1» = notViolated := by decide
theorem «95누10181-1_ok» : calibrated «95누10181-1» = notViolated := by decide
theorem «95누10181-2_ok» : calibrated «95누10181-2» = notViolated := by decide
theorem «95누13746-1_ok» : calibrated «95누13746-1» = violated := by decide
theorem «95누15575-1_ok» : calibrated «95누15575-1» = notViolated := by decide
theorem «95누15261-1_ok» : calibrated «95누15261-1» = notViolated := by decide
theorem «94누11958-1_ok» : calibrated «94누11958-1» = violated := by decide
theorem «95누13067-1_ok» : calibrated «95누13067-1» = notViolated := by decide
theorem «95누13739-1_fail» : calibrated «95누13739-1» ≠ notViolated := by decide
theorem «95누7239-1_ok» : calibrated «95누7239-1» = notViolated := by decide
theorem «96누9423-1_ok» : calibrated «96누9423-1» = notViolated := by decide
theorem «95누18383-1_ok» : calibrated «95누18383-1» = notViolated := by decide
theorem «97누4968-1_ok» : calibrated «97누4968-1» = notViolated := by decide
theorem «96누17486-1_ok» : calibrated «96누17486-1» = notViolated := by decide
theorem «96누17486-2_ok» : calibrated «96누17486-2» = notViolated := by decide
theorem «97누553-1_ok» : calibrated «97누553-1» = notViolated := by decide
theorem «97누7493-1_ok» : calibrated «97누7493-1» = notViolated := by decide
theorem «96누11495-1_ok» : calibrated «96누11495-1» = notViolated := by decide
theorem «97누18097-1_fail» : calibrated «97누18097-1» ≠ notViolated := by decide
theorem «97누18097-2_ok» : calibrated «97누18097-2» = notViolated := by decide
theorem «97누13115-1_ok» : calibrated «97누13115-1» = notViolated := by decide
theorem «97누6476-1_ok» : calibrated «97누6476-1» = notViolated := by decide
theorem «98두7060-1_ok» : calibrated «98두7060-1» = notViolated := by decide
theorem «98두2669-1_ok» : calibrated «98두2669-1» = notViolated := by decide
theorem «98두17968-1_ok» : calibrated «98두17968-1» = notViolated := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «92누114-1_literal_fails» : literal «92누114-1» ≠ notViolated := by decide
theorem «92누12919-1_literal» : literal «92누12919-1» = notViolated := by decide
theorem «92누12919-2_literal_fails» : literal «92누12919-2» ≠ notViolated := by decide
theorem «92누18399-1_literal» : literal «92누18399-1» = notViolated := by decide
theorem «91누9893-1_literal» : literal «91누9893-1» = notViolated := by decide
theorem «91누9893-2_literal» : literal «91누9893-2» = notViolated := by decide
theorem «92누12483-1_literal» : literal «92누12483-1» = notViolated := by decide
theorem «90누10384-1_literal» : literal «90누10384-1» = notViolated := by decide
theorem «90누10384-2_literal» : literal «90누10384-2» = notViolated := by decide
theorem «93누517-1_literal» : literal «93누517-1» = notViolated := by decide
theorem «93누517-2_literal_fails» : literal «93누517-2» ≠ notViolated := by decide
theorem «93누6232-1_literal» : literal «93누6232-1» = notViolated := by decide
theorem «93누18945-1_literal» : literal «93누18945-1» = violated := by decide
theorem «93누20726-1_literal» : literal «93누20726-1» = notViolated := by decide
theorem «93누22517-1_literal» : literal «93누22517-1» = notViolated := by decide
theorem «93누22517-2_literal» : literal «93누22517-2» = violated := by decide
theorem «93누15588-1_literal» : literal «93누15588-1» = notViolated := by decide
theorem «93누15588-2_literal_fails» : literal «93누15588-2» ≠ notViolated := by decide
theorem «94누4523-1_literal» : literal «94누4523-1» = notViolated := by decide
theorem «94누11347-1_literal_fails» : literal «94누11347-1» ≠ notViolated := by decide
theorem «94누11750-1_literal» : literal «94누11750-1» = notViolated := by decide
theorem «94누6871-1_literal» : literal «94누6871-1» = notViolated := by decide
theorem «94누6574-1_literal» : literal «94누6574-1» = notViolated := by decide
theorem «94누6574-2_literal_fails» : literal «94누6574-2» ≠ notViolated := by decide
theorem «94누12159-1_literal» : literal «94누12159-1» = violated := by decide
theorem «94누3629-1_literal_fails» : literal «94누3629-1» ≠ notViolated := by decide
theorem «94누14308-1_literal» : literal «94누14308-1» = notViolated := by decide
theorem «95누7376-1_literal» : literal «95누7376-1» = notViolated := by decide
theorem «95누9815-1_literal» : literal «95누9815-1» = notViolated := by decide
theorem «95누9815-2_literal_fails» : literal «95누9815-2» ≠ notViolated := by decide
theorem «94누14025-1_literal» : literal «94누14025-1» = notViolated := by decide
theorem «95누10525-1_literal» : literal «95누10525-1» = notViolated := by decide
theorem «95누10181-1_literal» : literal «95누10181-1» = notViolated := by decide
theorem «95누10181-2_literal» : literal «95누10181-2» = notViolated := by decide
theorem «95누13746-1_literal» : literal «95누13746-1» = violated := by decide
theorem «95누15575-1_literal_fails» : literal «95누15575-1» ≠ notViolated := by decide
theorem «95누15261-1_literal» : literal «95누15261-1» = notViolated := by decide
theorem «94누11958-1_literal» : literal «94누11958-1» = violated := by decide
theorem «95누13067-1_literal» : literal «95누13067-1» = notViolated := by decide
theorem «95누13739-1_literal_fails» : literal «95누13739-1» ≠ notViolated := by decide
theorem «95누7239-1_literal» : literal «95누7239-1» = notViolated := by decide
theorem «96누9423-1_literal» : literal «96누9423-1» = notViolated := by decide
theorem «95누18383-1_literal» : literal «95누18383-1» = notViolated := by decide
theorem «97누4968-1_literal» : literal «97누4968-1» = notViolated := by decide
theorem «96누17486-1_literal» : literal «96누17486-1» = notViolated := by decide
theorem «96누17486-2_literal» : literal «96누17486-2» = notViolated := by decide
theorem «97누553-1_literal» : literal «97누553-1» = notViolated := by decide
theorem «97누7493-1_literal» : literal «97누7493-1» = notViolated := by decide
theorem «96누11495-1_literal» : literal «96누11495-1» = notViolated := by decide
theorem «97누18097-1_literal_fails» : literal «97누18097-1» ≠ notViolated := by decide
theorem «97누18097-2_literal» : literal «97누18097-2» = notViolated := by decide
theorem «97누13115-1_literal_fails» : literal «97누13115-1» ≠ notViolated := by decide
theorem «97누6476-1_literal» : literal «97누6476-1» = notViolated := by decide
theorem «98두7060-1_literal» : literal «98두7060-1» = notViolated := by decide
theorem «98두2669-1_literal» : literal «98두2669-1» = notViolated := by decide
theorem «98두17968-1_literal» : literal «98두17968-1» = notViolated := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("92누114-1", «92누114-1», notViolated),
  ("92누12919-1", «92누12919-1», notViolated),
  ("92누12919-2", «92누12919-2», notViolated),
  ("92누18399-1", «92누18399-1», notViolated),
  ("91누9893-1", «91누9893-1», notViolated),
  ("91누9893-2", «91누9893-2», notViolated),
  ("92누12483-1", «92누12483-1», notViolated),
  ("90누10384-1", «90누10384-1», notViolated),
  ("90누10384-2", «90누10384-2», notViolated),
  ("93누517-1", «93누517-1», notViolated),
  ("93누517-2", «93누517-2», notViolated),
  ("93누6232-1", «93누6232-1», notViolated),
  ("93누18945-1", «93누18945-1», violated),
  ("93누20726-1", «93누20726-1», notViolated),
  ("93누22517-1", «93누22517-1», notViolated),
  ("93누22517-2", «93누22517-2», violated),
  ("93누15588-1", «93누15588-1», notViolated),
  ("93누15588-2", «93누15588-2», notViolated),
  ("94누4523-1", «94누4523-1», notViolated),
  ("94누11347-1", «94누11347-1», notViolated),
  ("94누11750-1", «94누11750-1», notViolated),
  ("94누6871-1", «94누6871-1», notViolated),
  ("94누6574-1", «94누6574-1», notViolated),
  ("94누6574-2", «94누6574-2», notViolated),
  ("94누12159-1", «94누12159-1», violated),
  ("94누3629-1", «94누3629-1», notViolated),
  ("94누14308-1", «94누14308-1», notViolated),
  ("95누7376-1", «95누7376-1», notViolated),
  ("95누9815-1", «95누9815-1», notViolated),
  ("95누9815-2", «95누9815-2», notViolated),
  ("94누14025-1", «94누14025-1», notViolated),
  ("95누10525-1", «95누10525-1», notViolated),
  ("95누10181-1", «95누10181-1», notViolated),
  ("95누10181-2", «95누10181-2», notViolated),
  ("95누13746-1", «95누13746-1», violated),
  ("95누15575-1", «95누15575-1», notViolated),
  ("95누15261-1", «95누15261-1», notViolated),
  ("94누11958-1", «94누11958-1», violated),
  ("95누13067-1", «95누13067-1», notViolated),
  ("95누13739-1", «95누13739-1», notViolated),
  ("95누7239-1", «95누7239-1», notViolated),
  ("96누9423-1", «96누9423-1», notViolated),
  ("95누18383-1", «95누18383-1», notViolated),
  ("97누4968-1", «97누4968-1», notViolated),
  ("96누17486-1", «96누17486-1», notViolated),
  ("96누17486-2", «96누17486-2», notViolated),
  ("97누553-1", «97누553-1», notViolated),
  ("97누7493-1", «97누7493-1», notViolated),
  ("96누11495-1", «96누11495-1», notViolated),
  ("97누18097-1", «97누18097-1», notViolated),
  ("97누18097-2", «97누18097-2», notViolated),
  ("97누13115-1", «97누13115-1», notViolated),
  ("97누6476-1", «97누6476-1», notViolated),
  ("98두7060-1", «98두7060-1», notViolated),
  ("98두2669-1", «98두2669-1», notViolated),
  ("98두17968-1", «98두17968-1», notViolated)
]

end VJK.NTS.GoodFaith.Holdout
