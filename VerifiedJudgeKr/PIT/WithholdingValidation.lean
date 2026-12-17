import VerifiedJudgeKr.PIT.Withholding

/-!
# 원천징수 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit127/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Withholding.Validation

open Verdict

/-- 2013두7711-1 (선고 20150326). 원심은 배당소득의 실질귀속자를 명의자인 TMW Hansol로 보아 한·독 조세조약 5% 제한세율이 적용된다며 처분을 위법하다고 판단하였다. 대법원은 TMW Hansol이 인적·물적 조직이 없는 도관으로서 TMW가 실질적으로 지배·관리하였고 명의와 실질의 괴리가 조세회피 목적에서 비롯되었으므로 실질귀속자는 TMW라고 보아 원심을 파기환송하였다. 투과과세 단체 -/
def «2013두7711-1» : Facts := { date := 20150326, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2013두10267-1 (선고 20160114). 원고는 홍콩 자회사의 사채·대출금 보증채무 이행으로 외국법인 채권자에게 원리금을 지급하면서 원천징수하지 않았다. 원심은 지급주체가 내국법인이고 자회사를 국외사업장으로 볼 수 없어 제93조 제1호 본문 (가)목의 국내원천소득이라며 처분을 적법하다고 보았고, 대법원은 제93조 제1호 단서 적용 주장을 배척한 원심을 수긍하여 상고를 기각하였다. -/
def «2013두10267-1» : Facts := { date := 20060316, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2016두39290-1 (선고 20160908). 원심은 룩셈부르크 법인 Delphi International이 미국 법인으로부터 증여받은 주식의 양도소득을 계산하면서 취득가액을 본문 조항에 따라 산정한 원천징수 처분을 적법하다고 보았다. 대법원은 본문 조항이 수증소득 과세 규정이 아니라 원천지국 과세권이 인정되는 양도소득의 범위를 정한 것에 불과하여 한·룩 조세조약 제21조 제1호나 국조법 제28조에 반 -/
def «2016두39290-1» : Facts := { date := 20160908, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2013두23317-1 (선고 20161109). 원심은 아일랜드 소외 1 회사의 설립 목적, 인적 구성, 의사결정 과정, 거래구조 등에 비추어 그 회사가 도관에 불과하고 이자소득의 실질귀속자는 일본 법인인 소외 2 회사이며 형식과 실질의 괴리가 조세회피 목적에서 비롯되었다고 판단하였다. 대법원은 실질과세원칙과 한·아일랜드 조세조약 해석에 관한 법리오해가 없다며 이를 수긍하였다. -/
def «2013두23317-1» : Facts := { date := 20161109, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2013두23317-2 (선고 20161109). 원심은 일본 법인 이사들이 도관회사 이사를 겸직하고 그 중 1인이 원고들의 대표이사이기도 하며 원고들의 재무상태가 일본 법인에 정기 보고된 점 등에 비추어 원고들이 실질귀속자를 알 수 없었던 경우가 아니라고 보아 정당한 사유를 부정하였다. 대법원은 이를 수긍하여 상고를 기각하였다. -/
def «2013두23317-2» : Facts := { date := 20161109, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2014두8650-1 (선고 20161201). 원고가 2003. 9. 19. 외국법인에 지급한 배당소득에 관하여, 원심은 과세전 적부심사 심리기간 동안 징수권 소멸시효가 정지되지 않고 과세예고통지도 시효중단사유나 민법상 최고에 해당하지 않는다고 보아 징수권 소멸시효 완성을 인정하였다. 대법원은 이를 정당하다고 보아 피고의 상고를 기각하였다(배당소득 부분 징수처분 위법). -/
def «2014두8650-1» : Facts := { date := 20030919, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2014두8650-2 (선고 20161201). 원고는 시행령 제162조의2 제3항이 모법의 위임 없이 지급명세서 제출의무를 지운 무효 규정이라고 주장하였다. 대법원은 제120조의2 제1항의 지급명세서 제출의무자는 제98조의 원천징수의무자를 의미하고, 제98조 제6항 단서가 상장 시 구주 양도의 경우 발행법인을 원천징수의무자로 정하므로 시행령 조항은 모법의 의미를 명시한 것에 불과하여 유효하다고 보아 원 -/
def «2014두8650-2» : Facts := { date := 20161201, income := some .foreign, subject := some true, payer := some true }

/-- 2015두55134-1 (선고 20170711). 원고 하나금융이 2012. 3. 5. 양도대금 중 10%를 원천징수하여 납부하였고, 피고는 2010년 선지급분에 대하여 원고 하나금융에 2010 사업연도 원천징수처분을 하였다. 원심은 원고 에스씨에이가 직원·사업활동 없이 한·벨 조세조약상 비과세 혜택을 받기 위해 설립된 도관회사로서 양도소득의 실질귀속자가 아니라고 판단하였고, 대법원은 증명책임에 관한 설시 -/
def «2015두55134-1» : Facts := { date := 20120305, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2015두55134-2 (선고 20170711). 원심은 버뮤다 6개 상위투자자들이 설립국 법령과 실질에 비추어 구성원과 독립된 권리·의무 귀속주체인 외국법인이므로 그 귀속분에 대하여 최종투자자들을 실질귀속자로 볼 수 없고, 버뮤다와는 조세조약이 없어 최종투자자 거주지국 조약을 적용할 수 없다고 판단하였다. 대법원은 이를 수긍하였다. -/
def «2015두55134-2» : Facts := { date := 20120305, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2015두55134-3 (선고 20170711). 원심은 론스타 유에스의 유한책임사원인 최종투자자 38명이 모두 미국 거주자로서 미국에서 납세의무를 부담하므로 그 귀속분에는 한·미 조세조약 제16조 제1항이 적용되어 원천지국 과세가 면제된다고 보아 원고들 주장을 일부 받아들였다. 대법원은 피고의 상고를 기각하였다. -/
def «2015두55134-3» : Facts := { date := 20120305, income := some .foreign, subject := some false, payer := some true, paid := some true, ownerOk := some true }

/-- 2014두2256-3 (선고 20171222). 원고는 2005. 7. 취득한 전환사채를 2008. 3. 14. 매도하면서 보유기간 이자소득에 대해 원천징수하지 않았다. 대법원은 구 법인세법 제73조 제8항에 따라 매도 법인은 원천징수의무자로 보며, 실제 이익의 유무나 처분손실 발생과 무관하게 법정 산식에 따른 금액을 원천징수할 의무가 있다고 보아, 원천징수불이행 가산세 부과처분을 적법하다고 본 원심 결 -/
def «2014두2256-3» : Facts := { date := 20080314, income := some .interest, subject := some true, payer := some true, paid := some true }

/-- 2017두59253-1 (선고 20171228). 원고(한국씨티은행)는 에스씨에이의 재산관리인으로서 2008. 4. 11.경부터 2011. 7. 20.경까지 7회 배당금에 대해 15% 제한세율로 원천징수하였다. 원심은 에스씨에이가 직원·사업활동 없이 조세회피를 위해 설립된 도관회사로서 배당소득의 실질귀속자가 아니라고 보아 처분을 정당하다고 판단하였고, 대법원은 이를 수긍하였다. -/
def «2017두59253-1» : Facts := { date := 20080411, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2017두59253-2 (선고 20171228). 원심은 상위투자자들이 설립국 법령과 실질에 비추어 구성원과 독립된 권리·의무 귀속주체인 외국법인이므로 배당소득이 이들에게 귀속되고, 버뮤다와 조세조약이 없어 최종투자자 거주지국 조약을 적용할 수 없으며, LSP 보유 론스타 유에스 지분 상응분에도 한·미 조세조약을 적용할 수 없다고 보았다. 대법원은 이를 수긍하였다. -/
def «2017두59253-2» : Facts := { date := 20080411, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2017두59253-3 (선고 20171228). 원심은 원고가 성실하게 조사하였음에도 실질귀속자가 에스씨에이가 아니라는 사실을 알 수 없었다고 보기 어렵다며 가산세 부과를 정당하다고 보았고, 대법원은 원천징수의무자에게 실질귀속자 기준 원천징수의무가 있다는 전제에서 이를 수긍하였다. -/
def «2017두59253-3» : Facts := { date := 20080411, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2017두59253-4 (선고 20171228). 원심은 론스타 유에스의 유한책임사원 38명이 모두 미국 거주자로서 미국에서 납세의무를 부담하므로 그들에게 귀속되는 배당소득 부분에는 한·미 조세조약이 적용된다고 보아 그 범위에서 처분을 위법하다고 판단하였고, 대법원은 피고의 상고를 기각하였다. -/
def «2017두59253-4» : Facts := { date := 20080411, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2017두48550-2 (선고 20180208). 원심은 원고 은행이 당좌예금계약상 어음금 지급 외에 원천징수업무를 명시적으로 위탁받지 않았고, 할인에 관여하지 않았으며 수수료 액수 등에 비추어 묵시적 위임 의사도 추단하기 어렵다며 구 법인세법 제73조 제4항의 원천징수의무를 부정하였다. 대법원은 이를 수긍하고, 원고 은행이 제73조 제1항의 이자소득 지급자라는 주장은 새로운 주장일 뿐 아니라 자신의 채무 -/
def «2017두48550-2» : Facts := { date := 20180208, income := some .interest, subject := some true, payer := some false, paid := some true }

/-- 2015두2710-1 (선고 20180228). 원고 지점은 2010 사업연도 본점 차입금 중 출자지분 6배 초과분 지급이자를 손금불산입하였고 피고는 2011. 7. 18. 이를 배당으로 소득처분하여 소득금액변동통지를 하였다. 원심은 조세조약상 배당소득이 아니라는 이유만으로 처분이 위법하다고 보았으나, 대법원은 국내세법상 배당 간주되는 국내원천 배당소득으로서 조특법상 국제금융거래 이자 면제 대상이 아니고 -/
def «2015두2710-1» : Facts := { date := 20110718, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2015두2710-2 (선고 20180228). 원심은 배당소득의 지급시기를 확정할 수 없어 원천징수의무가 성립하지 않는다고 판단하였다. 대법원은 과소자본 조항이 초과분 이자를 배당으로 처분된 것으로 간주하므로 원천징수의무는 소득금액변동통지 수령일이 아니라 이자 지급으로 이미 성립하였고, 시행령 제192조 제2항 삭제는 영향이 없다며 원심을 파기하였다. -/
def «2015두2710-2» : Facts := { date := 20110718, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2017두48543-1 (선고 20180424). 원심은 원고 은행들이 당좌계좌에서 어음금을 지급대행하는 사실행위를 한 것에 불과하고 자신의 채무변제로 이자소득을 지급한 것이 아니어서 제73조 제1항의 지급자에 해당하지 않는다고 보았고, 대법원은 이를 수긍하여 원천징수납부불성실 가산세 등 처분이 위법하다고 본 원심을 유지하였다. -/
def «2017두48543-1» : Facts := { date := 20180424, income := some .interest, subject := some true, payer := some false, paid := some true }

/-- 2017두48543-2 (선고 20180424). 원심은 원고들이 어음금 지급이라는 사실행위를 위탁받았을 뿐이고, 지급 수탁자에게 원천징수의무를 지우는 명시적 규정 없이 제73조 제5항의 '대리'에 포함시키는 것은 허용되지 않는 확장·유추해석이며, 원고들은 할인 정보도 알 수 없었다고 판단하였다. 대법원은 이를 정당하다고 보았다. -/
def «2017두48543-2» : Facts := { date := 20180424, income := some .interest, subject := some true, payer := some false, paid := some true }

/-- 2017두33008-1 (선고 20181115). 원고는 2011. 5. 31. 사용허락 계약 후 2013. 12.까지 VIH에 사용료를 지급하면서 한·헝가리 조세조약 제12조 제1항에 따라 원천징수하지 않았다. 원심은 조세절감 측면 등만으로 실질귀속자를 네덜란드 모회사 VGN으로 보아 처분이 적법하다고 하였으나, 대법원은 VIH가 사용료를 타인에게 이전할 의무 없이 사용·수익권을 향유한 수익적 소유자이고 -/
def «2017두33008-1» : Facts := { date := 20181115, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2018두38376-1 (선고 20181129). 원고는 2006. 9. 20.부터 2009. 3. 30.까지 6회에 걸쳐 CHDS에 배당금을 지급하며 5% 제한세율로 원천징수하였다. 원심은 조세절감 측면 등만으로 실질귀속자를 미국 모회사 CI로 보아 처분이 적법하다고 하였으나, 대법원은 CHDS가 배당소득을 이전할 의무 없이 사용·수익권을 향유한 수익적 소유자이고 충분한 실체를 갖춘 중간지주회사 겸 공동 -/
def «2018두38376-1» : Facts := { date := 20060920, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2016두42883-1 (선고 20181227). 원고가 2010년 IV IL에 지급한 사용료에 관하여, 원심은 IV IL이 형식상 거래당사자 역할만 수행하였고 실질귀속자는 미국 법인 IV US이며 그 괴리가 한·아일랜드 조세조약 적용을 통한 조세회피 목적에서 비롯되었다고 보아 조약 적용을 부정하였다. 대법원은 이유설시에 부적절한 부분이 있으나 결론은 정당하다며 원고의 상고를 기각하였다. -/
def «2016두42883-1» : Facts := { date := 20181227, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2016두42883-2 (선고 20181227). 원심은 IV US에 실질 귀속된 사용료 중 국내 등록 특허 사용료 부분만 국내원천소득이고 나머지는 국내원천소득이 아니어서 그에 대응하는 처분 부분은 위법하다고 판단하였다. 대법원은 국조법 제28조에 따라 한미조세협약이 우선 적용되고 특허권 속지주의상 국내 미등록 특허의 사용대가는 관념할 수 없다며 피고의 상고를 기각하였다. -/
def «2016두42883-2» : Facts := { date := 20181227, income := some .foreign, subject := some false, payer := some true, paid := some true }

/-- 2016두841-1 (선고 20190627). 환송판결(2013두7704)에 따라 원심은 배당소득 지급 당시 TMW 구성원 중 독일에서 포괄적 납세의무를 부담하지 않는 오스트리아·룩셈부르크 거주자 비율 해당 금액에는 구 법인세법 제98조 제1항 제3호의 25% 세율을 적용하여야 한다고 판단하였고, 명의자인 독일 유한회사들(GmbH 1, 2)에 5% 제한세율을 적용할 수는 없다고 보았다. 대법원은 이를  -/
def «2016두841-1» : Facts := { date := 20190627, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2016두841-2 (선고 20190627). 원심은 독일 거주자 구성원 비율 해당분에 한·독 조세조약 제10조 제2항 (나)목의 15% 제한세율을 적용해야 한다고 보았다. 대법원은 제27조 제2항은 실질과세원칙을 배제하는 특별규정이 아니며, TMW가 아시아 부동산 투자라는 사업목적으로 투자를 진행한 점 등에 비추어 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼았다고 보기 어려워 제 -/
def «2016두841-2» : Facts := { date := 20190627, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2017두38645-1 (선고 20190704). 원심은 납세고지서에 세율 기재가 누락되어 세액 산출근거 기재 하자가 있다며 본세 징수처분을 위법하다고 보았다. 대법원은 과세표준과 산출세액이 특정 액수로 기재되고 20% 과소적용을 증액한다는 안내가 명시되어 원고가 정당한 세율 25%를 쉽게 알 수 있었으므로 불복에 지장이 없어 징수처분이 위법하지 않다며 원심을 파기하였다. -/
def «2017두38645-1» : Facts := { date := 20190704, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2017두38645-2 (선고 20190704). 원고는 승계한 매매계약상 정산완료일인 2008. 11. 28.까지 잔대금을 지급하지 못해 계약금 590억 원이 말레이시아 라부안 소재 외국법인 CDL에 위약금으로 몰취되었다. 원심은 몰취의 경우 매수인에게 원천징수의무가 없다며 처분을 위법하다고 보았으나, 대법원은 구 법인세법 제98조 제1항의 '지급'에는 계약금이 위약금으로 몰취된 경우도 포함되므로 원고는 -/
def «2017두38645-2» : Facts := { date := 20081128, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2016두865-1 (선고 20190711). 환송판결(2013두7711)에 따라 원심은 TMW 구성원 중 오스트리아·룩셈부르크 거주자 비율 해당분에는 구 법인세법 제98조 제1항 제3호의 25% 세율을 적용하고, 명의자 TMW Hansol에 5% 제한세율을 적용할 수 없다고 판단하였다. 대법원은 환송판결 취지에 따른 것으로 정당하다며 원고의 상고를 기각하였다. -/
def «2016두865-1» : Facts := { date := 20190711, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2016두865-2 (선고 20190711). 원심은 독일 거주자 비율 해당분에 15% 제한세율을 적용하여야 한다고 보았다. 대법원은 제27조 제2항은 실질과세원칙을 배제하는 특별규정이 아니고, TMW가 아시아 부동산 투자라는 사업목적으로 TMW Hansol을 통해 투자하였더라도 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼았다고 보기 어렵다며 피고의 상고를 기각하였다. -/
def «2016두865-2» : Facts := { date := 20190711, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2016두30132-1 (선고 20191224). 원고 데카리얼은 2007. 9.부터 2010. 10.까지 원고 데카임모빌리언에 배당금을 지급하며 5% 제한세율로 원천징수하였고, 피고는 수익적 소유자를 펀드로 보아 15% 세율로 징수처분 및 제2차 납세의무자 부과처분을 하였다. 원심은 5% 세율이 적용되어야 한다며 처분을 위법하다고 보았고, 대법원은 데카임모빌리언이 펀드와 함께 하나의 집합투자기구로 기능하 -/
def «2016두30132-1» : Facts := { date := 20191224, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2016두35212-1 (선고 20191224). 명동리얼은 2008. 9.부터 2012. 6.까지 원고에게 배당금을 지급하며 5% 제한세율로 원천징수하였고, 피고는 수익적 소유자를 펀드로 보아 15% 세율로 명동리얼에 징수처분을 하고 원고를 제2차 납세의무자로 지정하였다. 원심은 펀드가 외국법인이 아니라는 이유로 부과처분을 위법하다고 보았는데, 대법원은 그 이유설시는 부적절하나 원고가 펀드와 함께 하나의 -/
def «2016두35212-1» : Facts := { date := 20191224, income := some .foreign, subject := some true, paid := some true, ownerOk := some true }

/-- 2016두35854-1 (선고 20200116). 원고들(보관은행)은 2006년부터 2011년까지 SICAV에 배당·이자를 지급하며 한·룩 조세조약상 15%·10% 제한세율로 원천징수하였고, 피고들은 조약 적용대상이 아니라며 20% 등 세율로 원천징수 법인세를 부과하였다. 대법원은 SICAV가 룩셈부르크 법상 법인세 납세의무자로서 포괄적 납세의무를 부담하는 거주자이고 집합투자기구법상 면세된다는 이유로 거주 -/
def «2016두35854-1» : Facts := { date := 20200116, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2016두35854-2 (선고 20200116). 대법원은 SICAV가 공모형 집합투자기구로서 자신의 재량과 명의로 투자하고 지급청구권을 직접 행사하는 등 투자자 모집, 투자, 수익 분배라는 고유한 경제적 활동을 하였으므로 수익적 소유자에 해당하여 제한세율이 적용되어야 한다며, 처분이 위법하다고 본 원심을 수긍하였다. -/
def «2016두35854-2» : Facts := { date := 20200116, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2016두35854-3 (선고 20200116). 대법원은 제28조의 '유사한 법에서 의미하는 지주회사'는 자회사 지배를 유일한 사업목적으로 하고 1929년 법 등과 유사한 법에 의해 과세특례를 받는 지주회사를 뜻하며, 단지 투자수익을 얻기 위해 증권을 취득하는 SICAV는 이에 해당하지 않는다고 보아 원심을 수긍하였다. -/
def «2016두35854-3» : Facts := { date := 20200116, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2019두47100-1 (선고 20220224). 원고는 2013 사업연도에 마이크로소프트에 사용료를 지급하며 상계 후 잔액에 대해서만 원천징수하였고, 피고는 차액을 고지하였다. 원심은 국내 미등록 특허권 사용료는 한미조세협약상 국내원천소득이 아니고 기타소득에도 해당하지 않으며, 국내 등록 특허 사용대가 부분 액수를 확인할 자료가 없어 원고가 자인하는 정당세액이 기납부세액에 미치지 못하므로 처분이 위법하다 -/
def «2019두47100-1» : Facts := { date := 20220224, income := some .foreign, subject := some false, payer := some true, paid := some true }

/-- 2017두31347-1 (선고 20220331). 원고 한국다우코닝은 2009. 11. 29. 감자대가를, 2012. 10. 4. 배당금을 네덜란드 법인 원고 다우코닝코리아에 지급하며 한·네덜란드 조세협약 제한세율로 원천징수하였다. 원심은 네덜란드 법인들의 설립 경위, 인적·물적 설비, 사업활동 등에 비추어 실질귀속자는 DCC이고 의제배당도 DCC의 취득가액을 기준으로 산정해야 하며, 이는 한미조세협약 제 -/
def «2017두31347-1» : Facts := { date := 20091129, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some false }

/-- 2021두36202-1 (선고 20251106). 원고는 감면 후 과세대상 배당금에 조약상 제한세율 5%를 적용해야 한다고 주장하였으나, 원심은 조약상 제한세율이 적용되는 감면 전 배당금은 과세표준이 아니라 국내법상 산정한 조세의 상한으로만 기능하므로, 감면 후 과세대상 배당금에 법인세법상 20%를 적용한 금액이 총배당액의 5%를 넘지 않는 이상 그 금액이 원천징수세액이라고 보았다. 대법원은 이를 수긍하여 -/
def «2021두36202-1» : Facts := { date := 20251106, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2022두31112-1 (선고 20260108). 스웨덴 법인은 설립 당시 취득한 지분 65%에 대하여만 조세감면결정을 받았고 이후 내국투자가로부터 추가 취득한 35%에 대하여는 별도 감면결정을 받지 않았다. 원심은 추가 지분 배당금은 감면을 받을 수 없다고 보았고, 대법원은 감면결정이 외국인투자 기여분을 도출하는 필수 전제이므로 별도 감면결정 없는 기존주식 취득분에는 감면이 적용되지 않는다며 이를 수긍하 -/
def «2022두31112-1» : Facts := { date := 20260108, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2022두31112-2 (선고 20260108). 원심은 시행령 제116조의2 제13항에 따라 '감면 후 과세분 배당금에 국내법상 세율을 적용한 금액'과 '배당금 총액에 조약상 제한세율(10%)을 적용한 금액' 중 적은 금액으로 산정하여야 한다며 같은 취지의 처분을 적법하다고 보았고, 대법원은 이를 수긍하였다. -/
def «2022두31112-2» : Facts := { date := 20260108, income := some .foreign, subject := some true, payer := some true, paid := some true, ownerOk := some true }

/-- 2022두31112-3 (선고 20260108). 원심은 원고가 주장하는 사정만으로는 원천징수의무 해태를 탓할 수 없는 정당한 사유가 있다고 보기 어렵다고 판단하였고, 대법원은 이를 수긍하였다. -/
def «2022두31112-3» : Facts := { date := 20260108, income := some .foreign, subject := some true, payer := some true, paid := some true }

/-- 2022두33507-1 (선고 20260402). 원고는 2018. 8. 31. 미국법인으로부터 상표를 양수하고 2018. 9. 10. 대금을 지급하며 원천징수분 법인세를 납부한 후 환급 경정청구를 하였으나 거부되었다. 원심은 대금이 장래 불확정 조건에 좌우되는 조건부 변동대가가 아니어서 한미조세협약 제14조 제4항 제b호의 사용료소득이 아니라고 판단하였고, 대법원은 이를 정당하다고 보았다. -/
def «2022두33507-1» : Facts := { date := 20180910, income := some .foreign, subject := some false, payer := some true, paid := some true }

/-- 2022두33507-2 (선고 20260402). 대법원은 자본적 자산의 의미는 협약 문맥에 따라 체결 당시(1976년) 미국 내국세법상 의미를 참고하여 파악해야 하고, 상표는 당시 제1221조의 제외사유(감가상각 대상 등)에 해당하지 않아 자본적 자산이므로 그 양도소득에 대하여 우리나라에 과세권이 없다며, 이유설시 일부 부적절에도 원심 결론을 수긍하였다. 또한 국조법 제28조는 조약 적용 국면에서는 조약 -/
def «2022두33507-2» : Facts := { date := 20180910, income := some .foreign, subject := some false, payer := some true, paid := some true }

/-- 2026두30733-1 (선고 20260910). 원고는 2010년 주식교환 양도차익(조특법 제38조로 과세이연)을 자본잉여금으로 계상하였다가 2015. 10.경 이를 자본에 전입하여 주주들이 무상주를 취득하였고, 피고는 의제배당에 대한 원천징수분 배당소득세와 지급명세서미제출가산세를 고지하였다. 원심은 '잉여금'은 세무조정 전의 회계·상법상 잉여금이고 과세이연되었더라도 그 자본전입에 따른 무상주 가액은 의 -/
def «2026두30733-1» : Facts := { date := 20260910, income := some .dividend, subject := some true, payer := some true, paid := some true }

theorem «2013두7711-1_ok» : calibrated «2013두7711-1» = lawful := by decide
theorem «2013두10267-1_ok» : calibrated «2013두10267-1» = lawful := by decide
theorem «2016두39290-1_ok» : calibrated «2016두39290-1» = lawful := by decide
theorem «2013두23317-1_ok» : calibrated «2013두23317-1» = lawful := by decide
theorem «2013두23317-2_ok» : calibrated «2013두23317-2» = lawful := by decide
theorem «2014두8650-1_fail» : calibrated «2014두8650-1» ≠ unlawful := by decide
theorem «2014두8650-2_ok» : calibrated «2014두8650-2» = lawful := by decide
theorem «2015두55134-1_ok» : calibrated «2015두55134-1» = lawful := by decide
theorem «2015두55134-2_ok» : calibrated «2015두55134-2» = lawful := by decide
theorem «2015두55134-3_ok» : calibrated «2015두55134-3» = unlawful := by decide
theorem «2014두2256-3_ok» : calibrated «2014두2256-3» = lawful := by decide
theorem «2017두59253-1_ok» : calibrated «2017두59253-1» = lawful := by decide
theorem «2017두59253-2_ok» : calibrated «2017두59253-2» = lawful := by decide
theorem «2017두59253-3_ok» : calibrated «2017두59253-3» = lawful := by decide
theorem «2017두59253-4_fail» : calibrated «2017두59253-4» ≠ unlawful := by decide
theorem «2017두48550-2_ok» : calibrated «2017두48550-2» = unlawful := by decide
theorem «2015두2710-1_fail» : calibrated «2015두2710-1» ≠ undetermined := by decide
theorem «2015두2710-2_ok» : calibrated «2015두2710-2» = lawful := by decide
theorem «2017두48543-1_ok» : calibrated «2017두48543-1» = unlawful := by decide
theorem «2017두48543-2_ok» : calibrated «2017두48543-2» = unlawful := by decide
theorem «2017두33008-1_fail» : calibrated «2017두33008-1» ≠ unlawful := by decide
theorem «2018두38376-1_fail» : calibrated «2018두38376-1» ≠ unlawful := by decide
theorem «2016두42883-1_ok» : calibrated «2016두42883-1» = lawful := by decide
theorem «2016두42883-2_ok» : calibrated «2016두42883-2» = unlawful := by decide
theorem «2016두841-1_ok» : calibrated «2016두841-1» = lawful := by decide
theorem «2016두841-2_fail» : calibrated «2016두841-2» ≠ unlawful := by decide
theorem «2017두38645-1_ok» : calibrated «2017두38645-1» = lawful := by decide
theorem «2017두38645-2_ok» : calibrated «2017두38645-2» = lawful := by decide
theorem «2016두865-1_ok» : calibrated «2016두865-1» = lawful := by decide
theorem «2016두865-2_fail» : calibrated «2016두865-2» ≠ unlawful := by decide
theorem «2016두30132-1_fail» : calibrated «2016두30132-1» ≠ unlawful := by decide
theorem «2016두35212-1_fail» : calibrated «2016두35212-1» ≠ unlawful := by decide
theorem «2016두35854-1_fail» : calibrated «2016두35854-1» ≠ unlawful := by decide
theorem «2016두35854-2_fail» : calibrated «2016두35854-2» ≠ unlawful := by decide
theorem «2016두35854-3_fail» : calibrated «2016두35854-3» ≠ unlawful := by decide
theorem «2019두47100-1_ok» : calibrated «2019두47100-1» = unlawful := by decide
theorem «2017두31347-1_ok» : calibrated «2017두31347-1» = lawful := by decide
theorem «2021두36202-1_ok» : calibrated «2021두36202-1» = lawful := by decide
theorem «2022두31112-1_ok» : calibrated «2022두31112-1» = lawful := by decide
theorem «2022두31112-2_ok» : calibrated «2022두31112-2» = lawful := by decide
theorem «2022두31112-3_ok» : calibrated «2022두31112-3» = lawful := by decide
theorem «2022두33507-1_ok» : calibrated «2022두33507-1» = unlawful := by decide
theorem «2022두33507-2_ok» : calibrated «2022두33507-2» = unlawful := by decide
theorem «2026두30733-1_ok» : calibrated «2026두30733-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013두7711-1_literal» : literal «2013두7711-1» = lawful := by decide
theorem «2013두10267-1_literal» : literal «2013두10267-1» = lawful := by decide
theorem «2016두39290-1_literal» : literal «2016두39290-1» = lawful := by decide
theorem «2013두23317-1_literal» : literal «2013두23317-1» = lawful := by decide
theorem «2013두23317-2_literal» : literal «2013두23317-2» = lawful := by decide
theorem «2014두8650-1_literal_fails» : literal «2014두8650-1» ≠ unlawful := by decide
theorem «2014두8650-2_literal» : literal «2014두8650-2» = lawful := by decide
theorem «2015두55134-1_literal» : literal «2015두55134-1» = lawful := by decide
theorem «2015두55134-2_literal» : literal «2015두55134-2» = lawful := by decide
theorem «2015두55134-3_literal» : literal «2015두55134-3» = unlawful := by decide
theorem «2014두2256-3_literal» : literal «2014두2256-3» = lawful := by decide
theorem «2017두59253-1_literal» : literal «2017두59253-1» = lawful := by decide
theorem «2017두59253-2_literal» : literal «2017두59253-2» = lawful := by decide
theorem «2017두59253-3_literal» : literal «2017두59253-3» = lawful := by decide
theorem «2017두59253-4_literal_fails» : literal «2017두59253-4» ≠ unlawful := by decide
theorem «2017두48550-2_literal» : literal «2017두48550-2» = unlawful := by decide
theorem «2015두2710-1_literal_fails» : literal «2015두2710-1» ≠ undetermined := by decide
theorem «2015두2710-2_literal» : literal «2015두2710-2» = lawful := by decide
theorem «2017두48543-1_literal» : literal «2017두48543-1» = unlawful := by decide
theorem «2017두48543-2_literal» : literal «2017두48543-2» = unlawful := by decide
theorem «2017두33008-1_literal_fails» : literal «2017두33008-1» ≠ unlawful := by decide
theorem «2018두38376-1_literal_fails» : literal «2018두38376-1» ≠ unlawful := by decide
theorem «2016두42883-1_literal» : literal «2016두42883-1» = lawful := by decide
theorem «2016두42883-2_literal» : literal «2016두42883-2» = unlawful := by decide
theorem «2016두841-1_literal» : literal «2016두841-1» = lawful := by decide
theorem «2016두841-2_literal_fails» : literal «2016두841-2» ≠ unlawful := by decide
theorem «2017두38645-1_literal» : literal «2017두38645-1» = lawful := by decide
theorem «2017두38645-2_literal» : literal «2017두38645-2» = lawful := by decide
theorem «2016두865-1_literal» : literal «2016두865-1» = lawful := by decide
theorem «2016두865-2_literal_fails» : literal «2016두865-2» ≠ unlawful := by decide
theorem «2016두30132-1_literal_fails» : literal «2016두30132-1» ≠ unlawful := by decide
theorem «2016두35212-1_literal_fails» : literal «2016두35212-1» ≠ unlawful := by decide
theorem «2016두35854-1_literal_fails» : literal «2016두35854-1» ≠ unlawful := by decide
theorem «2016두35854-2_literal_fails» : literal «2016두35854-2» ≠ unlawful := by decide
theorem «2016두35854-3_literal_fails» : literal «2016두35854-3» ≠ unlawful := by decide
theorem «2019두47100-1_literal» : literal «2019두47100-1» = unlawful := by decide
theorem «2017두31347-1_literal» : literal «2017두31347-1» = lawful := by decide
theorem «2021두36202-1_literal» : literal «2021두36202-1» = lawful := by decide
theorem «2022두31112-1_literal» : literal «2022두31112-1» = lawful := by decide
theorem «2022두31112-2_literal» : literal «2022두31112-2» = lawful := by decide
theorem «2022두31112-3_literal» : literal «2022두31112-3» = lawful := by decide
theorem «2022두33507-1_literal» : literal «2022두33507-1» = unlawful := by decide
theorem «2022두33507-2_literal» : literal «2022두33507-2» = unlawful := by decide
theorem «2026두30733-1_literal» : literal «2026두30733-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013두7711-1", «2013두7711-1», lawful),
  ("2013두10267-1", «2013두10267-1», lawful),
  ("2016두39290-1", «2016두39290-1», lawful),
  ("2013두23317-1", «2013두23317-1», lawful),
  ("2013두23317-2", «2013두23317-2», lawful),
  ("2014두8650-1", «2014두8650-1», unlawful),
  ("2014두8650-2", «2014두8650-2», lawful),
  ("2015두55134-1", «2015두55134-1», lawful),
  ("2015두55134-2", «2015두55134-2», lawful),
  ("2015두55134-3", «2015두55134-3», unlawful),
  ("2014두2256-3", «2014두2256-3», lawful),
  ("2017두59253-1", «2017두59253-1», lawful),
  ("2017두59253-2", «2017두59253-2», lawful),
  ("2017두59253-3", «2017두59253-3», lawful),
  ("2017두59253-4", «2017두59253-4», unlawful),
  ("2017두48550-2", «2017두48550-2», unlawful),
  ("2015두2710-1", «2015두2710-1», undetermined),
  ("2015두2710-2", «2015두2710-2», lawful),
  ("2017두48543-1", «2017두48543-1», unlawful),
  ("2017두48543-2", «2017두48543-2», unlawful),
  ("2017두33008-1", «2017두33008-1», unlawful),
  ("2018두38376-1", «2018두38376-1», unlawful),
  ("2016두42883-1", «2016두42883-1», lawful),
  ("2016두42883-2", «2016두42883-2», unlawful),
  ("2016두841-1", «2016두841-1», lawful),
  ("2016두841-2", «2016두841-2», unlawful),
  ("2017두38645-1", «2017두38645-1», lawful),
  ("2017두38645-2", «2017두38645-2», lawful),
  ("2016두865-1", «2016두865-1», lawful),
  ("2016두865-2", «2016두865-2», unlawful),
  ("2016두30132-1", «2016두30132-1», unlawful),
  ("2016두35212-1", «2016두35212-1», unlawful),
  ("2016두35854-1", «2016두35854-1», unlawful),
  ("2016두35854-2", «2016두35854-2», unlawful),
  ("2016두35854-3", «2016두35854-3», unlawful),
  ("2019두47100-1", «2019두47100-1», unlawful),
  ("2017두31347-1", «2017두31347-1», lawful),
  ("2021두36202-1", «2021두36202-1», lawful),
  ("2022두31112-1", «2022두31112-1», lawful),
  ("2022두31112-2", «2022두31112-2», lawful),
  ("2022두31112-3", «2022두31112-3», lawful),
  ("2022두33507-1", «2022두33507-1», unlawful),
  ("2022두33507-2", «2022두33507-2», unlawful),
  ("2026두30733-1", «2026두30733-1», lawful)
]

end VJK.PIT.Withholding.Validation
