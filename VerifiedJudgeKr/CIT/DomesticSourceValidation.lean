import VerifiedJudgeKr.CIT.DomesticSource

/-!
# 외국법인·비거주자 국내원천소득 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit93/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.DomesticSource.Validation

open Verdict

/-- 2013두7711-1 (선고 20150326). 파기환송. 원심은 배당소득의 실질귀속자를 명의자인 TMW Hansol로 보아 한·독 조세조약 제10조 제2항 (가)목의 5% 제한세율이 적용된다며 처분을 위법하다고 하였으나, 대법원은 TMW Hansol은 주식·배당소득을 지배·관리할 능력이 없고 TMW가 실질적으로 지배·관리하였으며 그 괴리가 오로지 조세회피 목적에서 비롯되었으므로 실질귀속자는 TMW라고  -/
def «2013두7711-1» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, entitySeparate := some true }

/-- 2015두50085-2 (선고 20151223). 구 법인세법 시행령 제88조 제1항 제8호 (나)목은 신주인수권 포기·신주 고가인수만 규정하고 상법 제418조 제2항에 따라 주주 아닌 자가 신주를 직접 배정받는 경우는 규정하지 않으므로, 기존 주주가 아닌 외국법인이 신주 저가인수로 분여받은 이익은 제93조 제11호 (자)목의 국내원천소득이 아니라고 하였다. 같은 취지에서 2008년분 원천징수 기타소득세  -/
def «2015두50085-2» : Facts := { date := 20081104, category := some .other, otherKind := some .misc, domesticAsset := some true }

/-- 2013두10267-1 (선고 20160114). 지급주체가 내국법인인 원고이고 해외 자회사 진로홍콩을 원고의 국외사업장으로 볼 수 없으므로 지급금은 구 법인세법 제93조 제1호 본문 (가)목의 국내원천소득이라고 본 원심을 지지하였다. 거주자·내국법인의 국외사업장이 직접 차용한 차입금의 이자를 제외하는 제1호 단서를 적용하여야 한다는 원고 주장을 배척하였다. -/
def «2013두10267-1» : Facts := { date := 20060316, category := some .interest, taxKind := some .corporate, domesticPayer := some true, loanInterest := some true }

/-- 2014두39784-1 (선고 20160610). 파기환송(경정청구 거부처분). 원심은 지연손해금이 한·미 조세조약 제13조 제6항의 이자에 해당한다고 보아 12% 제한세율이 적용된다며 경정거부처분을 위법하다고 하였으나(판결문의 원심 요약 문장은 '해당하지 아니하므로 … 적용되지 아니한다고 보아 … 위법하다'로 적혀 있어 문맥과 어긋남), 대법원은 채무의 이행지체로 인한 지연손해금은 본래의 계약 내용이 되 -/
def «2014두39784-1» : Facts := { date := 20101229, category := some .other, taxKind := some .corporate, otherKind := some .penalty, loanInterest := some false, exceedsLoss := some true, treatyBars := some false }

/-- 2016두47123-1 (선고 20161124). 경정청구 거부처분 사건. 계약서상 인도지연 시 계약가격이 조정되는 것으로 정하고 있고, 가격조정기간 경과 후에야 해제할 수 있으며 해제 시에는 가격조정조항이 적용되지 않는 점 등에 비추어 이 사건 금액은 선박가격에서 차감되는 금액일 뿐 선주에 대한 별개의 소득이 아니어서 선주의 국내원천소득으로 볼 수 없다고 본 원심을 지지하였다. 일부 선주에게 대금 전액을 -/
def «2016두47123-1» : Facts := { date := 20101229, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, exceedsLoss := some false }

/-- 2015두2611-1 (선고 20161215). SH는 한·벨 조세조약을 적용받아 양도소득세를 회피할 목적에서 비롯된 도관회사에 불과하여 양도소득의 실질귀속자가 아니므로 한·벨 조세조약 제13조에 따른 과세 면제를 받을 수 없고, 원고들(미국 델라웨어주·버뮤다 유한파트너쉽)은 구성원과 별개로 권리·의무의 주체가 될 수 있는 독자적 존재로서 구 법인세법상 외국법인이므로 개별 투자자가 아니라 원고들 자체가  -/
def «2015두2611-1» : Facts := { date := 20041217, category := some .realEstateGain, taxKind := some .corporate, assessed := some .entity, domesticAsset := some true, shareTransfer := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, distributes := some true, entitySeparate := some true }

/-- 2015두55134-1 (선고 20170711). SCA는 양도소득 과세를 회피하기 위하여 벨기에 거주자 자격을 취득하고자 설립된 도관회사에 불과하여 양도소득의 실질귀속자가 아니고, 6개 상위투자자는 설립국 법령과 단체의 실질에 비추어 구성원과 독립된 권리·의무 귀속주체로서 구 법인세법상 외국법인이어서 최종투자자들을 실질귀속자로 볼 수 없으며, 그 거주지인 버뮤다국과는 조세조약이 없으므로 최종투자자들의 거 -/
def «2015두55134-1» : Facts := { date := 20120209, category := some .securitiesGain, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, distributes := some true, entitySeparate := some true, ownershipPct := some 51 }

/-- 2015두55134-2 (선고 20170711). 론스타 유에스는 무한책임사원 LSP와 유한책임사원인 최종투자자 38명으로 구성되고 최종투자자들은 모두 미국 거주자로서 미국에서 (추상적·포괄적) 납세의무를 부담하므로, 양도소득 중 론스타 유에스의 유한책임사원들에게 귀속되는 부분에는 한·미 조세조약이 적용된다고 본 원심을 지지하였다(피고 상고기각). 판결문은 한·미 조세조약 제16조 제1항이 일방 체약국 거 -/
def «2015두55134-2» : Facts := { date := 20120209, category := some .securitiesGain, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some true, distributes := some true, ownershipPct := some 51 }

/-- 2015두1984-1 (선고 20171213). 외국법인 사이의 합병에 따른 내국법인 발행주식의 이전은 양도차익이 실현되는 자산의 양도로서 '주식의 양도'에 해당하고, 합병법인이 피합병법인 지분 전부를 보유하였거나 신주·합병교부금이 교부되지 않았더라도 마찬가지라고 하여 원심을 지지하였다. 외국법인은 내국법인과 원칙적으로 동일한 상황에 있다고 할 수 없으므로 내국법인 간 합병과 달리 과세하더라도 한·독 조 -/
def «2015두1984-1» : Facts := { date := 20051122, category := some .securitiesGain, taxKind := some .corporate, domesticAsset := some true, byMerger := some true, viaMarket := some false, treatyBars := some false }

/-- 2017두59253-1 (선고 20171228). SCA는 배당소득 과세를 회피하기 위하여 벨기에 거주자 자격을 취득하고자 설립된 도관회사에 불과하여 배당소득이 SCA에 귀속되었다고 볼 수 없고, 상위투자자들은 구성원과 독립된 권리·의무 귀속주체로서 구 법인세법상 외국법인이어서 배당소득은 상위투자자들에게 귀속되며, 버뮤다국과는 조세조약이 없으므로 최종투자자들의 거주지국 조세조약을 적용할 수 없고 LSP가  -/
def «2017두59253-1» : Facts := { date := 20110720, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false, distributes := some true, entitySeparate := some true }

/-- 2017두59253-2 (선고 20171228). 론스타 유에스의 최종투자자들은 모두 미국 거주자로서 미국에서 납세의무를 부담하므로 배당소득 중 그들에게 귀속되는 부분에는 한·미 조세조약이 적용된다고 본 원심을 지지하였다(피고 상고기각). 대법원 판결문은 '한·미 조세조약이 적용된다'는 데까지만 적고 그 부분에 적용되는 제한세율이나 취소 범위는 적지 않았다. owner_treaty_bars true와 ho -/
def «2017두59253-2» : Facts := { date := 20110720, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some true, distributes := some true, entitySeparate := some true }

/-- 2015두2710-1 (선고 20180228). 파기환송. 원심은 이 사건 금액이 한·싱가포르 조세조약상 배당소득에 해당하지 않는 이상 배당으로 소득처분한 소득금액변동통지가 위법하다고 하였으나, 대법원은 이 사건 금액은 구 국제조세조정법 제14조와 구 법인세법 제93조 제2호에 의하여 국내 세법상 배당으로 간주되는 이상 국내원천 배당소득에 해당하고, 다만 국내 세법보다 우선하는 한·싱가포르 조세조약상으로 -/
def «2015두2710-1» : Facts := { date := 20101229, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, loanInterest := some true, treatyBars := some false }

/-- 2017두33008-1 (선고 20181115). 파기환송. 원심은 조세절감의 측면 등을 들어 사용료 소득의 실질귀속자가 VGN이라고 보아 처분을 적법하다고 하였으나, 대법원은 VIH가 사용료 소득을 타인에게 이전할 법적·계약상 의무 없이 사용·수익권을 향유하여 한·헝가리 조세조약 제12조 제1항의 수익적 소유자에 해당한다고 볼 여지가 충분하고, 헝가리에서 뚜렷한 사업목적으로 정상적으로 사업을 영위하는 충 -/
def «2017두33008-1» : Facts := { date := 20181115, category := some .royalty, taxKind := some .corporate, royaltyKind := some .copyright, domesticPayer := some true, usedInKorea := some true, treatyBars := some true, conduit := some false, ownerTreatyBars := some true }

/-- 2018두38376-1 (선고 20181129). 파기환송. 원심은 조세절감의 측면 등을 들어 배당소득의 실질귀속자가 CI라고 보아 처분을 적법하다고 하였으나, 대법원은 CHDS가 배당소득을 타인에게 이전할 법적·계약상 의무 없이 사용·수익권을 향유하여 한·헝가리 조세조약 제10조 제2항의 수익적 소유자에 해당한다고 볼 여지가 충분하고(배당을 실시한 적이 없고 CI에 이전된 금액도 없음), 그룹 구조개편이 -/
def «2018두38376-1» : Facts := { date := 20090330, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some false, ownerTreatyBars := some true }

/-- 2016두42883-1 (선고 20181227). 원심은 IV IL이 형식상 거래당사자 역할만 하였고 2010년 지급된 사용료 소득의 실질귀속자는 지배회사인 미국법인 IV US이며 그 괴리는 오로지 한·아일랜드 조세협약을 적용받아 조세를 회피할 목적에서 비롯되었다고 보아 위 협약을 적용할 수 없다고 판단하였다. 대법원은 이유 설시에 부적절한 부분이 있으나 결론은 정당하다고 하여 원고(원천징수의무자) 상고를 -/
def «2016두42883-1» : Facts := { date := 20101229, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some true, treatyUseBased := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2016두42883-2 (선고 20181227). 원심은 IV US에 실질적으로 귀속된 사용료 중 국내에 등록된 특허권의 사용료 부분만 구 법인세법 제93조 제9호의 국내원천소득이고 나머지는 국내원천소득이 아니어서 그에 대응하는 처분 부분은 위법하다고 판단하였다. 대법원은 한미조세협약 제6조 제3항, 제14조 제4항의 해석상 국내 미등록 특허권에 관한 소득은 사용의 대가가 될 수 없다고 하여 원심을 지지하 -/
def «2016두42883-2» : Facts := { date := 20101229, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some true }

/-- 2017두48482-1 (선고 20190423). 파기환송. 대법원은 선수금이자가 부당이득반환이 아니라 재산권 계약의 해약으로 인한 손해배상이라는 원심 판단은 지지하였다. 그러나 선수금이자(연 6~7%)는 외국선주사들이 선수금 조달 과정에서 통상 부담하는 금융비용 등에 대한 전보로서 현실적으로 발생한 손해의 합리적 범위 내에 있어 실제 발생한 순자산 감소를 회복시키는 손해배상금이라고 보아, 이를 '지급 자 -/
def «2017두48482-1» : Facts := { date := 20110707, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, exceedsLoss := some false }

/-- 2018두35131-1 (선고 20190425). 원심은 그 판시 사정을 들어 쟁점 선수금이자가 구 법인세법 제93조 제11호 (나)목의 외국법인 국내원천소득에 해당한다고 볼 수 없다고 판단하였다. 대법원은 현실적인 손해에 대한 전보 범위 내의 배상금은 '지급 자체에 대한 손해를 넘어 배상받는 금전'이 아니라는 법리를 설시하고 원심이 정당하다고 하여 피고 상고를 기각하였다. 대법원 판결문에는 손해 범위에  -/
def «2018두35131-1» : Facts := { date := 20100916, category := some .other, taxKind := some .corporate, otherKind := some .penalty, domesticPayer := some true, exceedsLoss := some false }

/-- 2016두841-1 (선고 20190627). 환송 후 재상고심. 대법원은 GmbH 1, 2이(가) 원고 주식 보유 외에 별다른 사업활동이 없고 TMW와 소재지·연락처·이사가 같으며 받은 배당을 곧바로 TMW에 지급한 사실을 들어 TMW를 배당소득의 실질귀속자, GmbH 1, 2을(를) 귀속명의자에 불과하다고 보았다. GmbH 1, 2이(가) 5% 제한세율을 주장하는 것은 한·독 조세조약 제27조 제2 -/
def «2016두841-1» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2016두841-2 (선고 20190627). 원심은 배당소득 중 독일에서 포괄적 납세의무를 부담하는 독일 거주자 구성원 비율 부분에는 한·독 조세조약 제10조 제2항 (나)목의 15% 제한세율을 적용하여야 한다고 판단하였고, 대법원은 이를 환송판결에 따른 것으로 정당하다고 하였다. 또 TMW가 귀속명의자를 세워 주식을 취득하였더라도 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼은  -/
def «2016두841-2» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some true }

/-- 2016두841-3 (선고 20190627). 원심은 거주자증명서 등에 기초하여 TMW 구성원 중 독일 거주자와 그렇지 않은 오스트리아·룩셈부르크 거주자의 범위를 심리한 다음, 독일 거주자가 아닌 구성원 비율에 해당하는 금액에는 구 법인세법 제98조 제1항 제3호의 25% 세율을 적용하여야 한다고 판단하였다. 대법원은 이를 환송판결에 따른 것으로 정당하다고 하여 원고 상고를 기각하였다(조세조약상 거주자 -/
def «2016두841-3» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2016두865-1 (선고 20190711). 환송 후 재상고심. 대법원은 TMW Hansol이(가) 원고 주식 보유 외에 별다른 사업활동이 없고 TMW와 소재지·연락처·이사가 같으며 받은 배당을 곧바로 TMW에 지급한 사실을 들어 TMW를 배당소득의 실질귀속자, TMW Hansol을(를) 귀속명의자에 불과하다고 보았다. TMW Hansol이(가) 5% 제한세율을 주장하는 것은 한·독 조세조약 제27조 -/
def «2016두865-1» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2016두865-2 (선고 20190711). 원심은 배당소득 중 독일에서 포괄적 납세의무를 부담하는 독일 거주자 구성원 비율 부분에는 한·독 조세조약 제10조 제2항 (나)목의 15% 제한세율을 적용하여야 한다고 판단하였고, 대법원은 이를 환송판결에 따른 것으로 정당하다고 하였다. 또 TMW가 귀속명의자를 세워 주식을 취득하였더라도 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼은  -/
def «2016두865-2» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some true }

/-- 2016두865-3 (선고 20190711). 원심은 거주자증명서 등에 기초하여 TMW 구성원 중 독일 거주자와 그렇지 않은 오스트리아·룩셈부르크 거주자의 범위를 심리한 다음, 독일 거주자가 아닌 구성원 비율에 해당하는 금액에는 구 법인세법 제98조 제1항 제3호의 25% 세율을 적용하여야 한다고 판단하였다. 대법원은 이를 환송판결에 따른 것으로 정당하다고 하여 원고 상고를 기각하였다(조세조약상 거주자 -/
def «2016두865-3» : Facts := { date := 20081225, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2016두30132-1 (선고 20191224). 대법원은 독일 거주자인 데카임모빌리언이 ○○펀드와 함께 하나의 집합투자기구로 기능하였고 배당소득을 일반투자자 등 타인에게 이전할 법적·계약상 의무 없이 수익적 소유자로서 사용·수익권을 향유하였으므로, 주식을 직접 보유한 수익적 소유자인 독일 법인에 지급된 배당으로서 5% 제한세율이 적용되어야 한다고 보았다. 15% 제한세율을 적용한 처분이 위법하다고 한 원 -/
def «2016두30132-1» : Facts := { date := 20181223, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some false, ownerTreatyBars := some true, distributes := some true }

/-- 2016두35212-1 (선고 20191224). 대법원은 독일 거주자인 데카임모빌리언이 ○○펀드와 함께 하나의 집합투자기구로 기능하였고 배당소득을 일반투자자 등 타인에게 이전할 법적·계약상 의무 없이 수익적 소유자로서 사용·수익권을 향유하였으므로, 주식을 직접 보유한 수익적 소유자인 독일 법인에 지급된 배당으로서 5% 제한세율이 적용되어야 한다고 보았다. 원심은 ○○펀드가 독립된 권리·의무의 귀속주체가  -/
def «2016두35212-1» : Facts := { date := 20181223, category := some .dividend, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some false, ownerTreatyBars := some true, distributes := some true }

/-- 2016두35854-1 (선고 20200116). 대법원은 (1) SICAV는 룩셈부르크 법상 법인세 납세의무자로서 포괄적 납세의무를 부담하는 거주자이고 법인세가 면제된다는 이유로 거주자가 아니라고 할 수 없으며, (2) 집합투자기구로서 투자자 모집·투자·투자수익 분배 등 고유한 경제적 활동을 하여 배당 등의 수익적 소유자이고, (3) 단지 투자수익을 얻기 위해 증권을 취득하는 자로서 조약 제28조의 지주 -/
def «2016두35854-1» : Facts := { date := 20111230, taxKind := some .corporate, assessed := some .entity, domesticPayer := some true, domesticAsset := some true, treatyBars := some true, conduit := some false, ownerTreatyBars := some true, distributes := some true }

/-- 2018두36592-1 (선고 20220210). 원심은 국내 미등록 특허권에 대한 사용료가 원천징수대상 국내원천소득에 해당하지 않는다고 판단하였고, 대법원은 이를 정당하다고 하면서 대법원 2014. 11. 27. 선고 2012두18356 판결을 변경할 뚜렷한 근거가 없다고 하였다. 다만 판결 전체는 쟁점 2 때문에 파기환송되었다. 원천징수분 법인세 환급을 구하는 경정청구 거부처분 사건이다. -/
def «2018두36592-1» : Facts := { date := 20150112, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true }

/-- 2018두36592-2 (선고 20220210). 파기환송. 원심은 이러한 무형자산에 대한 사용료도 국내 미등록 특허권 사용료와 달리 볼 이유가 없어 국내원천소득이 아니라고 하였으나, 대법원은 삼성전자 등이 그 무형자산 중 발명·기술 등에 관한 비공개 정보를 국내에서 무선기기 제조에 사용하고 대가를 지급하였다면 그 사용료소득은 원천징수대상 국내원천소득이라고 하여 법리오해로 파기하였다. 대법원 판시는 '사용 -/
def «2018두36592-2» : Facts := { date := 20150112, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, treatyUseBased := some true }

/-- 2019두50946-2 (선고 20220210). 원심은 사용료 중 국내 미등록 특허권에 대한 사용료는 외국법인의 국내원천소득에 해당하지 않는다고 판단하였고, 대법원은 이를 정당하다고 하며 한미조세협약 해석에 관한 판례를 변경할 뚜렷한 근거가 없다고 하였다. 다만 판결 전체는 다른 쟁점(경정청구권자, 심리대상)으로 파기환송되었다. 지급은 2012~2015 사업연도로만 적혀 있어 event_date는 nul -/
def «2019두50946-2» : Facts := { date := 20151214, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true }

/-- 2019두50946-3 (선고 20220210). 피고는 국내 미등록 특허권 사용료 부분이 구 법인세법 제93조 제10호 (차)목의 기타소득이라고 주장하였으나, 원심은 계약 내용상 위 사용료는 제93조 제8호의 사용료소득에 해당함이 명백하고 기타소득 요건을 갖추었다고 인정할 증거가 없다고 배척하였다. 대법원은 이 판단에 기타소득에 관한 법리오해가 없다고 하였다. (차)목의 내용은 판결문에 적혀 있지 않아  -/
def «2019두50946-3» : Facts := { date := 20151214, category := some .other, taxKind := some .corporate, domesticPayer := some true }

/-- 2019두47100-1 (선고 20220224). 원심은 사용료 중 국내 미등록 특허권에 대한 사용료는 외국법인의 국내원천소득에 해당하지 않는다고 판단하였고, 대법원은 국내세법과 조세조약의 관계, 특허권 속지주의, 국내법에 의한 조약배제에 관한 법리오해가 없다고 하여 피고 상고를 기각하였다. 지급 시기는 '2013 사업연도'로만 적혀 있어 event_date는 null. -/
def «2019두47100-1» : Facts := { date := 20151214, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true }

/-- 2019두47100-2 (선고 20220224). 원심은 계약 내용상 위 사용료는 구 법인세법 제93조 제8호의 사용료소득에 해당함이 명백하고 기타소득 요건을 갖추었다고 인정할 증거가 없다는 이유로 피고 주장을 배척하였다. 대법원은 소득구분에 관한 법리오해가 없다고 하였다. (차)목의 내용은 판결문에 적혀 있지 않아 other_kind는 null. -/
def «2019두47100-2» : Facts := { date := 20151214, category := some .other, taxKind := some .corporate, domesticPayer := some true }

/-- 2017두31347-1 (선고 20220331). 원심은 네덜란드 법인들의 설립 경위, 임원 구성, 인적·물적 설비, 사업활동 내역, 감자대가의 지급·사용 내역 등을 들어 감자대가와 배당금의 실질귀속자는 DCC이고 의제배당소득도 DCC의 감자 대상 주식 취득가액을 기준으로 산정하여야 한다고 판단하였다. 또 의제배당 과세가 한미조세협약 제16조(주식양도소득 면세)에 위배된다는 주장을 배척하였다. 대법원은 실 -/
def «2017두31347-1» : Facts := { date := 20121004, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, domesticAsset := some true, conduit := some true, ownerTreatyBars := some false }

/-- 2018두58332-1 (선고 20220512). 원심은 외국법인 국내사업장이 국외지배주주인 본점으로부터 차입한 돈에도 과소자본세제가 적용되고, 구 국제조세조정법 제14조에 따라 배당으로 처분된 지급이자 상당액은 구 법인세법 제93조 제2호에 따라 본점의 소득을 구성한다고 판단하였다. 또 위 지급이자는 한·호주 조세조약 제11조 제4항의 이자에 해당하고, 국내 고정사업장인 지점이 부담하는 것이어서 손금불산 -/
def «2018두58332-1» : Facts := { date := 20181223, category := some .dividend, taxKind := some .corporate, domesticPayer := some true, loanInterest := some true, treatyBars := some false }

/-- 2018두39621-1 (선고 20220728). 원심은 발급사분담금 전액이 상표권 사용의 대가로서 사용료소득에 해당하고 국내원천소득이어서 지급조서 제출의무가 있다고 판단하였고, 대법원은 이 부분을 정당하다고 하였다. 대법원은 원고들이 참가인 상표를 부착하여 신용카드를 발급하는 등으로 국내에서 상표권을 사용한다고 보았다. 다만 정당세액 재계산을 위하여 법인세 처분에 관한 원고들 패소 부분 전부가 파기환송되 -/
def «2018두39621-1» : Facts := { date := 20071230, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, usedInKorea := some true, treatyUseBased := some true, treatyBars := some false }

/-- 2018두39621-2 (선고 20220728). 파기환송. 원심은 발급사일일분담금 중 신용결제금액·현금서비스금액의 각 0.01% 부분은 사용료소득, 나머지는 사업소득이라고 보았다. 대법원은 발급사일일분담금은 참가인의 국제결제 네트워크 시스템을 통한 포괄적 역무의 대가이고 카드의 국외 사용 과정에서 원고들이 상표권을 사용한다는 것은 관념하기 어려우며 하나의 소득을 나눌 합리적 근거가 없으므로 그 전부가 사 -/
def «2018두39621-2» : Facts := { date := 20071230, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, usedInKorea := some false, treatyUseBased := some true }

/-- 2022두51031-1 (선고 20240725). 파기환송(원고 패소 부분 중 2006 사업연도 법인세·법인세할 주민세 부분). 원심은 매출수익 전부가 국내사업장의 사업 등과 관련하여 제공받은 경제적 이익으로서 제93조 제11호 (차)목의 국내원천 기타소득이라고 보았으나, 대법원은 국내에서 승선한 여객·선적한 화물에 관련된 소득만이 제93조 제5호의 국내원천 사업소득이고 국외 선적분은 국내원천소득이 아니며 -/
def «2022두51031-1» : Facts := { date := 20061229, category := some .other, taxKind := some .corporate, otherKind := some .benefit }

/-- 2021두59908-1 (선고 20250918). 전원합의체 파기환송. 지급일은 '2014 사업연도'로만 나와 event_date는 null. 원심은 국내 미등록 특허권에 대한 사용료라는 이유만으로 국내원천소득이 아니라고 보았으나, 다수의견은 그 특허기술이 국내에서의 제조·판매 등에 사실상 사용된 데 대한 대가라면 구 법인세법 제93조 제8호 단서 후문, 한미조세협약 제6조 제3항, 제14조 제4항에 따라 -/
def «2021두59908-1» : Facts := { date := 20151214, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true }

/-- 2022두35091-1 (선고 20260108). 파기환송. (1) 실질귀속: 소외 1 회사(미국법인)가 계약 당사자로서 사용료를 받았고 제3자에게 이전할 의무가 없으며 인적·물적 설비를 갖추고 사용료를 실질적으로 지배·관리하였다는 이유로, 캐나다법인이 실질귀속자임을 전제로 한 피고의 한·캐나다 조세협약 적용 주장을 배척한 원심은 정당하다고 하였다(한미조세협약 적용). (2) 원심은 국내 미등록 특허권에  -/
def «2022두35091-1» : Facts := { date := 20171010, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, conduit := some false }

/-- 2022두33507-1 (선고 20260402). 상고기각(피고 상고). 양수일 2018. 8. 31., 지급일 2018. 9. 10. 매매대금은 상표의 매각대가일 뿐 '조건부 변동대가'가 아니어서 한미조세협약 제14조 제4항 제b호의 사용료소득이 아니라는 원심 판단은 정당하고, 상표는 협약 제16조 제1항의 자본적 자산이어서 그 양도소득에 대하여 우리나라에 과세권이 없다는 원심 결론도 정당하다고 하였다. -/
def «2022두33507-1» : Facts := { date := 20180910, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true, treatyBars := some true }

/-- 2022두66002-1 (선고 20260409). 파기환송(피고 상고). 양도일 2014. 11. 26., 대가는 '그 무렵' 지급. 대가가 확정적 고정대가로서 '조건부 변동대가'가 아니어서 한미조세협약 제14조 제4항 제b호의 사용료소득이 아니라는 원심 판단은 정당하다고 하였다. 그러나 이 사건 특허 등은 원고가 사업에 사용하는 재산으로서 감가상각 공제가 허용되는 재산이어서 협약 제16조 제1항의 자본적 -/
def «2022두66002-1» : Facts := { date := 20141126, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, registeredInKorea := some false, treatyUseBased := some true }

/-- 2023두54761-1 (선고 20260409). 파기환송(피고 상고). 계약금은 노하우 등의 매각 대가로 받은 확정적 고정대가로서 '조건부 변동대가'가 아니어서 한미조세협약 제14조 제4항 제b호의 사용료소득이 아니라는 원심 판단, 협약 제16조 제1항 등 개별조항이 적용되면 제6조 제9항(국내법에 의한 원천 결정)은 적용되지 않는다는 원심 판단은 정당하다고 하였다. 그러나 이 사건 노하우 등은 원고가  -/
def «2023두54761-1» : Facts := { date := 20161110, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, treatyUseBased := some true }

/-- 2024두65607-1 (선고 20260409). 파기환송(피고 상고). 양도 2014. 12. 24.·2015. 12. 11., 지급 2015. 1. 22.·2016. 1. 7. (1) 거주자성: 원고들과 그 중간 1인 사원들은 모두 투과과세단체인 LLC이고 최상위의 LLC·LP도 구성원과세를 선택한 투과과세단체이므로, 그 구성원 전부가 미국에서 포괄적 납세의무를 부담하여야 소득 전부에 한미조세협약을 적 -/
def «2024두65607-1» : Facts := { date := 20160107, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, assessed := some .entity, domesticPayer := some true, treatyUseBased := some true }

/-- 2026두30813-1 (선고 20260903). 상고기각(원고 상고). 지급일 2017. 6. 22., 2017. 9. 26. 원고가 계약으로 이 사건 상표의 비독점적 사용권을 받아 전문매장 간판 등에 표시한 것은 구 상표법상 '상표의 사용'에 해당하고, 지급금액은 계약의 정산기준에 따라 지급된 상표 사용의 대가이며, 영업이익률 기준 양방향 정산이 예정되어 있었다는 사정만으로 사용료소득의 본질이 달라지지 -/
def «2026두30813-1» : Facts := { date := 20170926, category := some .royalty, taxKind := some .corporate, royaltyKind := some .patent, domesticPayer := some true, usedInKorea := some true, treatyBars := some false }

/-- 2026두30813-2 (선고 20260903). 지급금액이 상표 사용의 대가인 것 외에도 이탈리아 법인이 원고에게 제공한 품질기준 등에 관한 정보 또는 노하우에 대한 대가 차원에서 지급된 것으로 볼 수 있다는 원심 판단을 수긍하였다. 대법원은 (나)목의 사용료가 비공개 기술정보를 사용하는 대가라는 법리를 설시하였으나, 이 사건 품질기준 등이 비공개 정보라는 점을 명시적으로 인정한 대목은 없어 secret -/
def «2026두30813-2» : Facts := { date := 20170926, category := some .royalty, taxKind := some .corporate, royaltyKind := some .knowhow, domesticPayer := some true, usedInKorea := some true, treatyBars := some false }

theorem «2013두7711-1_ok» : calibrated «2013두7711-1» = lawful := by decide
theorem «2015두50085-2_fail» : calibrated «2015두50085-2» ≠ unlawful := by decide
theorem «2013두10267-1_ok» : calibrated «2013두10267-1» = lawful := by decide
theorem «2014두39784-1_ok» : calibrated «2014두39784-1» = lawful := by decide
theorem «2016두47123-1_ok» : calibrated «2016두47123-1» = unlawful := by decide
theorem «2015두2611-1_ok» : calibrated «2015두2611-1» = lawful := by decide
theorem «2015두55134-1_ok» : calibrated «2015두55134-1» = lawful := by decide
theorem «2015두55134-2_ok» : calibrated «2015두55134-2» = unlawful := by decide
theorem «2015두1984-1_ok» : calibrated «2015두1984-1» = lawful := by decide
theorem «2017두59253-1_ok» : calibrated «2017두59253-1» = lawful := by decide
theorem «2017두59253-2_ok» : calibrated «2017두59253-2» = unlawful := by decide
theorem «2015두2710-1_ok» : calibrated «2015두2710-1» = lawful := by decide
theorem «2017두33008-1_ok» : calibrated «2017두33008-1» = unlawful := by decide
theorem «2018두38376-1_ok» : calibrated «2018두38376-1» = unlawful := by decide
theorem «2016두42883-1_ok» : calibrated «2016두42883-1» = lawful := by decide
theorem «2016두42883-2_ok» : calibrated «2016두42883-2» = unlawful := by decide
theorem «2017두48482-1_ok» : calibrated «2017두48482-1» = unlawful := by decide
theorem «2018두35131-1_ok» : calibrated «2018두35131-1» = unlawful := by decide
theorem «2016두841-1_ok» : calibrated «2016두841-1» = lawful := by decide
theorem «2016두841-2_ok» : calibrated «2016두841-2» = unlawful := by decide
theorem «2016두841-3_ok» : calibrated «2016두841-3» = lawful := by decide
theorem «2016두865-1_ok» : calibrated «2016두865-1» = lawful := by decide
theorem «2016두865-2_ok» : calibrated «2016두865-2» = unlawful := by decide
theorem «2016두865-3_ok» : calibrated «2016두865-3» = lawful := by decide
theorem «2016두30132-1_ok» : calibrated «2016두30132-1» = unlawful := by decide
theorem «2016두35212-1_ok» : calibrated «2016두35212-1» = unlawful := by decide
theorem «2016두35854-1_ok» : calibrated «2016두35854-1» = unlawful := by decide
theorem «2018두36592-1_ok» : calibrated «2018두36592-1» = unlawful := by decide
theorem «2018두36592-2_ok» : calibrated «2018두36592-2» = lawful := by decide
theorem «2019두50946-2_ok» : calibrated «2019두50946-2» = unlawful := by decide
theorem «2019두50946-3_fail» : calibrated «2019두50946-3» ≠ unlawful := by decide
theorem «2019두47100-1_ok» : calibrated «2019두47100-1» = unlawful := by decide
theorem «2019두47100-2_fail» : calibrated «2019두47100-2» ≠ unlawful := by decide
theorem «2017두31347-1_ok» : calibrated «2017두31347-1» = lawful := by decide
theorem «2018두58332-1_ok» : calibrated «2018두58332-1» = lawful := by decide
theorem «2018두39621-1_ok» : calibrated «2018두39621-1» = lawful := by decide
theorem «2018두39621-2_ok» : calibrated «2018두39621-2» = unlawful := by decide
theorem «2022두51031-1_fail» : calibrated «2022두51031-1» ≠ unlawful := by decide
theorem «2021두59908-1_fail» : calibrated «2021두59908-1» ≠ undetermined := by decide
theorem «2022두35091-1_fail» : calibrated «2022두35091-1» ≠ undetermined := by decide
theorem «2022두33507-1_ok» : calibrated «2022두33507-1» = unlawful := by decide
theorem «2022두66002-1_fail» : calibrated «2022두66002-1» ≠ undetermined := by decide
theorem «2023두54761-1_fail» : calibrated «2023두54761-1» ≠ undetermined := by decide
theorem «2024두65607-1_fail» : calibrated «2024두65607-1» ≠ undetermined := by decide
theorem «2026두30813-1_ok» : calibrated «2026두30813-1» = lawful := by decide
theorem «2026두30813-2_ok» : calibrated «2026두30813-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두7711-1_literal_fails» : literal «2013두7711-1» ≠ lawful := by decide
theorem «2015두50085-2_literal_fails» : literal «2015두50085-2» ≠ unlawful := by decide
theorem «2013두10267-1_literal» : literal «2013두10267-1» = lawful := by decide
theorem «2014두39784-1_literal» : literal «2014두39784-1» = lawful := by decide
theorem «2016두47123-1_literal» : literal «2016두47123-1» = unlawful := by decide
theorem «2015두2611-1_literal_fails» : literal «2015두2611-1» ≠ lawful := by decide
theorem «2015두55134-1_literal_fails» : literal «2015두55134-1» ≠ lawful := by decide
theorem «2015두55134-2_literal» : literal «2015두55134-2» = unlawful := by decide
theorem «2015두1984-1_literal_fails» : literal «2015두1984-1» ≠ lawful := by decide
theorem «2017두59253-1_literal_fails» : literal «2017두59253-1» ≠ lawful := by decide
theorem «2017두59253-2_literal» : literal «2017두59253-2» = unlawful := by decide
theorem «2015두2710-1_literal» : literal «2015두2710-1» = lawful := by decide
theorem «2017두33008-1_literal» : literal «2017두33008-1» = unlawful := by decide
theorem «2018두38376-1_literal» : literal «2018두38376-1» = unlawful := by decide
theorem «2016두42883-1_literal_fails» : literal «2016두42883-1» ≠ lawful := by decide
theorem «2016두42883-2_literal» : literal «2016두42883-2» = unlawful := by decide
theorem «2017두48482-1_literal» : literal «2017두48482-1» = unlawful := by decide
theorem «2018두35131-1_literal» : literal «2018두35131-1» = unlawful := by decide
theorem «2016두841-1_literal_fails» : literal «2016두841-1» ≠ lawful := by decide
theorem «2016두841-2_literal» : literal «2016두841-2» = unlawful := by decide
theorem «2016두841-3_literal_fails» : literal «2016두841-3» ≠ lawful := by decide
theorem «2016두865-1_literal_fails» : literal «2016두865-1» ≠ lawful := by decide
theorem «2016두865-2_literal» : literal «2016두865-2» = unlawful := by decide
theorem «2016두865-3_literal_fails» : literal «2016두865-3» ≠ lawful := by decide
theorem «2016두30132-1_literal» : literal «2016두30132-1» = unlawful := by decide
theorem «2016두35212-1_literal» : literal «2016두35212-1» = unlawful := by decide
theorem «2016두35854-1_literal» : literal «2016두35854-1» = unlawful := by decide
theorem «2018두36592-1_literal» : literal «2018두36592-1» = unlawful := by decide
theorem «2018두36592-2_literal» : literal «2018두36592-2» = lawful := by decide
theorem «2019두50946-2_literal» : literal «2019두50946-2» = unlawful := by decide
theorem «2019두50946-3_literal_fails» : literal «2019두50946-3» ≠ unlawful := by decide
theorem «2019두47100-1_literal» : literal «2019두47100-1» = unlawful := by decide
theorem «2019두47100-2_literal_fails» : literal «2019두47100-2» ≠ unlawful := by decide
theorem «2017두31347-1_literal» : literal «2017두31347-1» = lawful := by decide
theorem «2018두58332-1_literal» : literal «2018두58332-1» = lawful := by decide
theorem «2018두39621-1_literal» : literal «2018두39621-1» = lawful := by decide
theorem «2018두39621-2_literal» : literal «2018두39621-2» = unlawful := by decide
theorem «2022두51031-1_literal_fails» : literal «2022두51031-1» ≠ unlawful := by decide
theorem «2021두59908-1_literal_fails» : literal «2021두59908-1» ≠ undetermined := by decide
theorem «2022두35091-1_literal_fails» : literal «2022두35091-1» ≠ undetermined := by decide
theorem «2022두33507-1_literal» : literal «2022두33507-1» = unlawful := by decide
theorem «2022두66002-1_literal_fails» : literal «2022두66002-1» ≠ undetermined := by decide
theorem «2023두54761-1_literal_fails» : literal «2023두54761-1» ≠ undetermined := by decide
theorem «2024두65607-1_literal_fails» : literal «2024두65607-1» ≠ undetermined := by decide
theorem «2026두30813-1_literal» : literal «2026두30813-1» = lawful := by decide
theorem «2026두30813-2_literal» : literal «2026두30813-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두7711-1", «2013두7711-1», lawful),
  ("2015두50085-2", «2015두50085-2», unlawful),
  ("2013두10267-1", «2013두10267-1», lawful),
  ("2014두39784-1", «2014두39784-1», lawful),
  ("2016두47123-1", «2016두47123-1», unlawful),
  ("2015두2611-1", «2015두2611-1», lawful),
  ("2015두55134-1", «2015두55134-1», lawful),
  ("2015두55134-2", «2015두55134-2», unlawful),
  ("2015두1984-1", «2015두1984-1», lawful),
  ("2017두59253-1", «2017두59253-1», lawful),
  ("2017두59253-2", «2017두59253-2», unlawful),
  ("2015두2710-1", «2015두2710-1», lawful),
  ("2017두33008-1", «2017두33008-1», unlawful),
  ("2018두38376-1", «2018두38376-1», unlawful),
  ("2016두42883-1", «2016두42883-1», lawful),
  ("2016두42883-2", «2016두42883-2», unlawful),
  ("2017두48482-1", «2017두48482-1», unlawful),
  ("2018두35131-1", «2018두35131-1», unlawful),
  ("2016두841-1", «2016두841-1», lawful),
  ("2016두841-2", «2016두841-2», unlawful),
  ("2016두841-3", «2016두841-3», lawful),
  ("2016두865-1", «2016두865-1», lawful),
  ("2016두865-2", «2016두865-2», unlawful),
  ("2016두865-3", «2016두865-3», lawful),
  ("2016두30132-1", «2016두30132-1», unlawful),
  ("2016두35212-1", «2016두35212-1», unlawful),
  ("2016두35854-1", «2016두35854-1», unlawful),
  ("2018두36592-1", «2018두36592-1», unlawful),
  ("2018두36592-2", «2018두36592-2», lawful),
  ("2019두50946-2", «2019두50946-2», unlawful),
  ("2019두50946-3", «2019두50946-3», unlawful),
  ("2019두47100-1", «2019두47100-1», unlawful),
  ("2019두47100-2", «2019두47100-2», unlawful),
  ("2017두31347-1", «2017두31347-1», lawful),
  ("2018두58332-1", «2018두58332-1», lawful),
  ("2018두39621-1", «2018두39621-1», lawful),
  ("2018두39621-2", «2018두39621-2», unlawful),
  ("2022두51031-1", «2022두51031-1», unlawful),
  ("2021두59908-1", «2021두59908-1», undetermined),
  ("2022두35091-1", «2022두35091-1», undetermined),
  ("2022두33507-1", «2022두33507-1», unlawful),
  ("2022두66002-1", «2022두66002-1», undetermined),
  ("2023두54761-1", «2023두54761-1», undetermined),
  ("2024두65607-1", «2024두65607-1», undetermined),
  ("2026두30813-1", «2026두30813-1», lawful),
  ("2026두30813-2", «2026두30813-2», lawful)
]

end VJK.CIT.DomesticSource.Validation
