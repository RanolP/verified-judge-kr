import VerifiedJudgeKr.NTS.Substance

/-!
# 실질과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts14/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Substance.Validation

open Verdict

/-- 2012두28636-1 (선고 20150129). 고객이 1층에서 쇠고기를 구입·계산함으로써 재화 공급은 종료되었고 원고가 2층에서 쇠고기를 조리하여 제공하지도 않았으므로, 단일 사업자가 양 매장을 함께 운영했다는 사정만으로 음식점 용역 공급으로 볼 수 없다. 과세처분이 위법하다고 본 원심을 지지하고 실질과세 원칙 법리오해 주장을 배척하였다. -/
def «2012두28636-1» : Facts := { date := 20091231, type := some .content, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2013두21373-1 (선고 20150723). Hanocal은 주식 취득·양도에 관하여 형식상 거래당사자 역할만 수행하였고 실질적 주체는 IPIC이며, 형식과 실질의 괴리는 오직 한·네 조세조약을 적용받아 조세를 회피할 목적에서 비롯되었다고 본 원심을 지지하였다. 실질과세 원칙은 조세조약 해석에도 적용된다. -/
def «2013두21373-1» : Facts := { date := 20060209, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2013두21373-2 (선고 20150723). 양도인을 내세운 것만 조세회피 목적에서 비롯되었고 양수인(원고)을 내세운 것에는 조세회피 목적이 없으므로 양도의 사법상 효과를 양수인에게 귀속시키는 것까지 부인할 수 없고, IPIC와 원고 간 직접 양도거래로 보아 과세할 수 있다. 원고가 이후 현대중공업에 양도한 거래의 실질귀속자가 IPIC라 하더라도 당초 양도가 명목상 양도로 되는 것은 아니라는 원심을  -/
def «2013두21373-2» : Facts := { date := 20060209, type := some .attribution, bySubstance := some false, gap := some true, avoidance := some false, specificRule := some false }

/-- 2014두40166-1 (선고 20150819). 원고는 주식양도에 관하여 형식상 거래당사자 역할만 수행했고 실질적 주체는 IPIC이며, 형식과 실질의 괴리는 한·네 조세조약을 적용받아 조세를 회피할 목적에서 비롯되었다고 본 원심을 지지하였다. 실질과세 원칙은 조세조약 해석에도 적용되므로 경정거부처분은 적법하다. -/
def «2014두40166-1» : Facts := { date := 20100812, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2010두1385-1 (선고 20150910). 2단계 매매계약은 가장행위에 불과하고 실질은 원고와 대유리젠트증권·한누리투자증권 사이의 직접 매매이므로 양도자인 원고가 실지 약정된 양도가액 173억 원을 과세표준으로 증권거래세 납세의무를 부담한다는 원심을 지지하였다(증권거래세 부분 상고기각). -/
def «2010두1385-1» : Facts := { date := 19991217, type := some .multistep, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2013두25399-1 (선고 20151126). 소외 3 회사는 조세피난처에 설립되어 재산 지배·관리 및 사업활동 능력이 없고 원고들이 지배권을 통해 의사결정과 자산관리를 하였으며 명의와 실질의 괴리는 소득을 유보하려는 조세회피 목적에서 비롯되었으므로 기지회사에 해당하고 그 소득은 원고들에게 직접 귀속된다. 이를 부정하여 처분을 위법하다고 본 원심을 파기하되, 원고 1의 거주자 여부와 소득금액 존재 등  -/
def «2013두25399-1» : Facts := { date := 20091231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2014두335-1 (선고 20151126). PGC는 조세피난처에 설립되어 재산 지배·관리 및 사업활동 능력이 없고 소외 1, 2가 지배권을 통하여 의사결정과 자산관리를 하였으며 명의와 실질의 괴리는 소득 유보를 위한 조세회피 목적에서 비롯되었으므로 기지회사에 해당하고, 분여이익은 소외 1, 2에게 직접 귀속되었다. 이를 부정하고 국제거래로 단정한 원심을 파기하고, 소외 1, 2의 거주자 여부와 국내 -/
def «2014두335-1» : Facts := { date := 20080201, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2011두26046-1 (선고 20160310). 소외 1은 주식 인수 과정에서 명의를 대여한 자에 불과하고 주주권을 실질적으로 행사한 것은 원고 1이므로, 설립 당시와 재취득 당시 원고들의 주식 비율은 모두 100%로 동일하여 증가분이 없다. 명의신탁약정이 무효이고 명의대여자가 주주라는 전제에서 5% 증가로 보아 처분을 적법하다고 한 원심을 파기환송하였다. -/
def «2011두26046-1» : Facts := { date := 20070330, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2015두2451-1 (선고 20160714). THUK는 설립 경위, 사업활동, 주식 취득 의사결정·비용부담·자금원천, 주주활동, 배당소득 사용 내역 등에 비추어 독립된 실체와 사업목적을 가진 중간지주회사로서 실질귀속자 또는 수익적 소유자에 해당할 여지가 충분하다. 자체 영업부서가 없거나 그룹 차원의 관여, 일부 조세부담 경감 가능성만으로 이를 부정한 원심을 파기환송하였다. -/
def «2015두2451-1» : Facts := { date := 20101231, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2015두52098-1 (선고 20160830). 국제마케팅비는 수입물품의 개별 광고가 아니라 독일 아디다스가 보유한 상표를 대중에 노출시켜 상표권 가치를 높이는 데 쓰인 비용이고, 지출 결정·정산 구조상 비용분담으로 보기 어려워 명목에도 불구하고 실질은 권리사용료에 해당한다. 계약상 권리사용료와 구분되었다는 사정만으로 실질을 달리 볼 수 없으므로, 처분을 위법하다고 본 원심을 파기환송하였다. -/
def «2015두52098-1» : Facts := { date := 20160830, type := some .content, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2013두23317-1 (선고 20161109). 소외 1 회사의 설립 목적, 이사·직원 현황과 의사결정 과정, 유동화사채 거래구조와 위험부담 등에 비추어 이자소득을 실질적으로 지배·관리하는 자는 소외 2 회사이고 형식과 실질의 괴리는 조세회피 목적에서 비롯되었다는 원심을 지지하였다. -/
def «2013두23317-1» : Facts := { date := 20161109, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2013두23317-2 (선고 20161109). 소외 2 회사 이사들이 소외 1 회사 이사를 겸직하고 원고들 대표이사이기도 했으며 자산관리회사가 원고들 재무상태를 소외 2 회사에 보고한 점 등에 비추어 원고들이 실질귀속자를 알 수 없었던 경우가 아니므로 정당한 사유가 없다는 원심을 지지하였다. -/
def «2013두23317-2» : Facts := { date := 20161109, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2015두2611-1 (선고 20161215). SH와 상위 지주회사는 론스타펀드III가 지배하며 조세회피를 위해 설계된 투자구조에 이용된 것으로 별개의 사업목적·활동이나 독립적 경제적 이익이 없고, 자금과 의사결정이 펀드에 의해 이루어졌으며 양도대금도 곧바로 분배되었으므로 오로지 한·벨 조세조약을 적용받아 양도소득세를 회피하기 위한 도관회사이다. 원고들은 구성원과 독립된 권리·의무 주체로서 외국법인에  -/
def «2015두2611-1» : Facts := { date := 20041217, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2015두46963-1 (선고 20170215). 교차증여는 상대방이 자기 직계후손에게 증여하지 않으면 자신도 하지 않았을 약정에 따른 것으로, 직접 증여와 동일한 효과를 얻으면서 합산과세·누진세율을 회피하려는 목적 외에 합당한 이유가 없으므로 구 상증세법 제2조 제4항에 따라 직접 증여로 재구성할 수 있다. 원심이 가장행위로 본 이유설시는 부적절하나 처분이 적법하다는 결론은 정당하다. -/
def «2015두46963-1» : Facts := { date := 20101230, type := some .multistep, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some true }

/-- 2016두51511-2 (선고 20170322). 외국증권업자인 원고가 ELW를 직접 발행할 수 없어 유동성공급자 방식을 택한 것이고, 발행사는 확정 수수료를 받고 위험을 이전하므로 비합리적 거래로 단정할 수 없으며, 최저발행가액 규제 등으로 시가에 근접한 인수도 어려웠다. 원고가 조세회피 목적으로 실질과 괴리되는 비합리적 형식을 취했다고 볼 수 없어 처분이 위법하다는 원심을 지지하였다. -/
def «2016두51511-2» : Facts := { date := 20170322, type := some .content, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2015두49320-1 (선고 20170407). 원고는 자기 명의로 낙찰받아 DDP 조건으로 판매계약을 체결하고 소유권·멸실위험·대금채권을 보유하였으며, 모회사의 지시나 위험 미부담은 모자회사 간 통상의 협력관계 등에 불과하고 관세회피 의도로 비정상적 이윤을 개재시킨 사정도 없으므로 수출입거래의 당사자는 원고이다. 원고를 판매대리인으로 보아 처분을 적법하다고 한 원심을 파기환송하였다. -/
def «2015두49320-1» : Facts := { date := 20170407, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2014두13706-1 (선고 20170531). 원고는 설립 시부터 실질적 1인 주주로서 주식 80%를 명의신탁하였고, 소외 5 등에게 이전한 것은 투자금 보전을 위한 양도담보에 불과하므로 담보 반환에 따른 명의개서는 주식 취득으로 과점주주가 된 경우가 아니며, 설령 그렇더라도 이전 5년 내 최고비율보다 증가하지 않아 비과세 대상이다. 처분이 위법하다는 원심을 지지하였다. -/
def «2014두13706-1» : Facts := { date := 20061031, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2015두55134-1 (선고 20170711). 원고 SCA는 한·벨 조세조약상 면제를 받을 목적으로 인수 직전 설립되었고 직원·사업활동·독립적 경제적 이익이 없으며 자금과 의사결정은 상위투자자 및 론스타 관계자가 주도하였으므로 과세회피를 위한 도관회사로서 실질귀속자가 아니다. 원고에게 증명책임이 있다고 전제한 부분은 부적절하나 결론은 정당하다. -/
def «2015두55134-1» : Facts := { date := 20120209, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2015두55134-2 (선고 20170711). 6개 상위투자자는 고유한 투자목적을 가진 영리단체로서 설립국 법령과 실질에 비추어 구성원과 독립된 권리·의무 귀속주체이므로 외국법인에 해당하고, 그 귀속분에 대하여 최종투자자를 실질귀속자로 볼 수 없다는 원심을 지지하였다. -/
def «2015두55134-2» : Facts := { date := 20120209, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

/-- 2017두44879-1 (선고 20171012). WWP 분담금은 주로 미국 본사의 상표 명칭과 로고를 대중에 노출시키는 데 쓰인 비용으로 원칙적으로 상표권자가 수행할 활동에 관한 것이고 상표권 가치 상승 시 추가 사용료를 요구할 이유가 있으므로, 명목에도 불구하고 실질은 권리사용 대가라는 원심을 지지하였다. -/
def «2017두44879-1» : Facts := { date := 20171012, type := some .content, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2015두53084-1 (선고 20171026). 원고는 소외 2의 지배하에 있던 페이퍼컴퍼니이고 원고 계좌에 입금된 돈은 즉시 다른 계좌로 이체되어 원고와 무관한 용도로 사용되었으며 주식도 소외 2가 원고 명의로 제3자에게 양도하였으므로, 143억 5,000만 원이 실질적으로 원고에게 귀속되었다고 보기 어렵다는 원심을 지지하였다. 피고가 든 2008두8499 등은 사안을 달리한다고 하였다. -/
def «2015두53084-1» : Facts := { date := 20101231, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some false }

/-- 2017두57516-1 (선고 20171222). 모회사와 티엔티 파이낸스는 독자적 실체를 가진 중간지주회사 내지 금융회사로서 도관으로 볼 수 없고, 원고는 유상증자 자금으로 재무구조를 개선하려는 뚜렷한 목적이 있었으며 조세회피 목적으로 채무를 계상했다는 증거도 부족하므로, 개별 행위가 독자적 의미 없는 중간행위로서 실질이 출자전환이라고 보기 어렵다. 처분을 위법하다고 본 원심을 지지하였다. -/
def «2017두57516-1» : Facts := { date := 20171222, type := some .multistep, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some true }

/-- 2017두59253-1 (선고 20171228). SCA는 한·벨 조세조약상 혜택을 받을 목적으로 설립되어 직원·사업활동이 없고 배당소득을 상위투자자에게 배분하는 중간 역할만 하였으므로 과세회피를 위한 도관회사로서 배당소득의 실질귀속자가 아니라는 원심을 지지하였다. -/
def «2017두59253-1» : Facts := { date := 20110720, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2017두59253-2 (선고 20171228). 상위투자자들은 고유한 사업목적을 가진 영리단체로서 구성원과 독립된 권리·의무 귀속주체이므로 외국법인에 해당하고 배당소득은 이들에게 귀속되며 최종투자자를 실질귀속자로 볼 수 없다는 원심을 지지하였다. -/
def «2017두59253-2» : Facts := { date := 20110720, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

/-- 2017두59253-4 (선고 20171228). 원고가 성실하게 조사하였음에도 실질귀속자가 SCA가 아니라는 사실을 알 수 없었다고 보기 어려우므로 실질귀속자 기준 원천징수의무가 있고 가산세 부과도 정당하다는 원심을 지지하였다. -/
def «2017두59253-4» : Facts := { date := 20110720, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2017두58236-1 (선고 20180228). 부동산 취득은 직접 취득과 주식 양수 방식 모두 가능하므로 분양권 이전 목적만으로 주식 양도를 부인할 수 없고, 프리미엄은 주식가치에 반영될 수 있으며 쟁점 금액이 씨티스타로부터 원고 등에게 직접 지급되었으므로 회사에 귀속된 후 사외유출되었다고 보기 어렵다. 설령 여러 단계 거래가 조세회피 수단이어도 그 금액이 회사에 귀속되는 것은 아니다. 이와 달리 본  -/
def «2017두58236-1» : Facts := { date := 20101231, type := some .multistep, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2018두35025-1 (선고 20180628). 원고가 세지 경영에 일부 관여한 사정은 있으나 설립자금 납입이나 소득 유용을 인정할 자료가 없고 제3자가 실질주주일 가능성도 배제할 수 없어 원고가 실질주주라는 과세요건 사실이 증명되지 않았다는 원심을 지지하였다. -/
def «2018두35025-1» : Facts := { date := 20101231, type := some .attribution, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2015두46239-1 (선고 20180724). 전환사채도 현물출자 목적물이 될 수 있고, 특수관계 없는 당사자 간에 엔화 환율 급등에 따른 손실 확대를 막기 위해 상법상 절차를 모두 거쳐 이루어진 합리적 거래로서 실질과 괴리되는 비합리적 형식이라 볼 사정이 없으므로 현물출자로 보아 차액 전부를 손금으로 인정해야 한다. 실질이 전환권 행사라고 본 원심을 파기환송하였다. -/
def «2015두46239-1» : Facts := { date := 20080829, type := some .content, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2016두51696-2 (선고 20180830). 외국증권업자로서 ELW를 직접 발행할 수 없어 유동성공급자 방식을 택하였고 발행사도 확정 수수료를 받고 위험을 이전하므로 비합리적 거래라 할 수 없으며, 최저발행가액 규제로 시가 인수도 어려웠으므로 조세회피 목적으로 합리적 이유 없이 실질과 괴리된 형식을 취했다고 볼 수 없다는 원심을 지지하였다. -/
def «2016두51696-2» : Facts := { date := 20180830, type := some .content, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2017두33008-1 (선고 20181115). VIH는 사용료를 타인에게 이전할 의무 없이 사용·수익권을 향유하여 수익적 소유자에 해당할 여지가 충분하고, 헝가리에서 뚜렷한 사업목적으로 상당한 규모의 실체를 갖추고 배포권과 사용료를 실질적으로 지배·관리하였으므로 명의와 실질의 괴리가 없다. 모회사에 대한 배당이나 조약국 구성 등 조세절감 측면만으로 VGN을 실질귀속자로 본 원심을 파기환송하였다. -/
def «2017두33008-1» : Facts := { date := 20131231, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2018두38376-1 (선고 20181129). CHDS는 배당소득을 타인에게 이전할 의무 없이 자회사 증자·투자 등에 사용하고 배당을 실시한 적도 없어 수익적 소유자에 해당할 여지가 충분하며, 그룹 구조개편이라는 독립된 사업목적으로 설립되어 상당한 인적·물적 실체를 갖추고 주주권을 스스로 행사하는 등 배당소득을 실질적으로 지배·관리하였으므로 명의와 실질의 괴리가 없다. 조세절감 측면만으로 CI를 실질귀 -/
def «2018두38376-1» : Facts := { date := 20090330, type := some .attribution, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2018두128-1 (선고 20181213). 원고가 BVI 법인 주식을 직접·간접 전부 소유하고 계좌 인출서명권을 보유하며 법인 소재지에서 아무런 경영활동이 없었으므로 명의자는 지배·관리 능력이 없고 원고가 실질적으로 지배·관리하였으며 그 괴리는 국내 소득세 회피 목적에서 비롯되었다는 원심을 지지하였다(다만 해당 부분은 별도로 부과제척기간 도과로 무효). -/
def «2018두128-1» : Facts := { date := 20021231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2018두128-4 (선고 20181213). Crest와 Core Capital은 배당금을 지배·관리할 능력이 없고 원고가 다층 지배구조를 통해 실질적으로 지배·관리하였으며 그 괴리는 국내 소득세 회피 목적에서 비롯되었으므로 원고에게 귀속된다. Core Capital 관련 원심 이유 일부는 부적절하나(주식은 Core Capital이 취득) 결론은 정당하다. -/
def «2018두128-4» : Facts := { date := 20081231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2018두128-6 (선고 20181213). 명의 법인들은 지배·관리 능력이 없고 원고가 지배권을 통하여 실질적으로 지배·관리하였으며, 투자·상속 목적이 포함되었더라도 그 괴리는 국내 소득세 회피 목적에서 비롯되었으므로 원고에게 귀속된다(Halcyon은 지분비율 70%). 투자목적을 이유로 법인 귀속으로 본 원심의 2005~2008년 부분을 파기환송하였다. -/
def «2018두128-6» : Facts := { date := 20081231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2016두42883-1 (선고 20181227). IV IL의 설립목적과 운영현황, 인적·물적 설비, 의사결정 과정, 사용료 소득의 지배·관리 등에 비추어 IV IL은 형식상 거래당사자일 뿐 실질귀속자는 IV US이고, 그 괴리는 오로지 한·아일랜드 조세조약을 적용받아 조세를 회피할 목적에서 비롯되었다는 원심 결론을 지지하였다(이유설시 일부 부적절). -/
def «2016두42883-1» : Facts := { date := 20101231, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2016두59546-1 (선고 20190411). 사채 발행은 자금조달이라는 사업상 목적이 있고, 원고의 인수 예정은 하나은행의 요구에 따른 것이며 각 참여자가 자기 사업목적에 따라 거래하였고, 행사가격은 특수관계 없는 자 사이에서 객관적으로 결정되었으며 원고는 장기간 주가하락 위험을 감수하였으므로 조세회피 목적의 우회거래로 볼 수 없다. 이와 달리 처분을 적법하다고 본 원심을 파기환송하였다. -/
def «2016두59546-1» : Facts := { date := 20121030, type := some .multistep, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some true }

/-- 2017두55268-2 (선고 20190411). 회사가 유동성 위기 타개를 위해 유리한 조건으로 사채를 발행한 사업상 목적이 있고, 원고의 매수는 저축은행의 요청에 따른 것이며, 행사가격은 특수관계 없는 자와 객관적으로 정해졌고 원고는 주가하락 위험을 감수하였으므로 조세회피 목적의 비정상적 거래로 볼 수 없다는 원심을 지지하였다. -/
def «2017두55268-2» : Facts := { date := 20100714, type := some .multistep, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some true }

/-- 2017두57899-2 (선고 20190411). 회사는 신규사업 자금조달이라는 사업상 목적이 있었고 원고의 매수는 캐피탈회사들의 요구에 따른 것이며, 매수가격은 시장 프리미엄 기준에 부합하고 행사가격도 객관적으로 결정되었으며 원고는 주가하락 위험을 감수하였으므로 증여세를 부당하게 회피하기 위한 비정상적 거래로 볼 수 없다는 원심을 지지하였다. -/
def «2017두57899-2» : Facts := { date := 20110628, type := some .multistep, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some true }

/-- 2016두841-2 (선고 20190627). GmbH 1, 2는 주식 보유 외 사업활동이 없고 TMW와 소재지·이사가 동일하며 독립된 인적 구성이 없고 자금을 모두 TMW로부터 받았으며 배당금을 곧바로 TMW에 지급하였으므로 귀속명의자에 불과하고 실질귀속자는 TMW이다. GmbH 1, 2에 대한 5% 제한세율 주장을 배척한 원심을 지지하였다. -/
def «2016두841-2» : Facts := { date := 20190627, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some false }

/-- 2016두841-3 (선고 20190627). TMW는 아시아 부동산 투자를 목적으로 다수 투자를 수행한 실체가 있고, GmbH 1, 2를 설립해 주식을 취득했더라도 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼았다고 보기 어려우므로 제27조 제2항으로 15% 제한세율을 배제할 수 없다는 원심을 지지하였다. -/
def «2016두841-3» : Facts := { date := 20190627, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some false, specificRule := some true }

/-- 2016두865-2 (선고 20190711). TMW Hansol은 사업활동·인적 구성이 없는 귀속명의자에 불과하여 5% 제한세율 주장은 제27조 제2항에 의해 허용되지 않으나, 아시아 부동산 투자 실체가 있는 TMW가 적정한 경제적 이유 없이 15% 제한세율 적용을 주요 목적으로 삼았다고 보기 어려우므로 TMW에 대한 15% 제한세율 배제는 할 수 없다고 하여 피고 상고를 기각하였다. -/
def «2016두865-2» : Facts := { date := 20190711, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some false, specificRule := some true }

/-- 2018두33449-2 (선고 20190725). 사채 발행은 인수자금 조달이라는 사업상 목적이 있고, 원고의 신주인수권증권 매수는 투자자 요구에 따른 것으로 시장 프리미엄 수준의 가격이었으며 행사가격도 객관적으로 정해졌고 행사이익은 주가 하락 위험을 감수한 결과이므로, 일련의 행위가 증여세를 부당하게 감소시키기 위해 비정상적으로 이루어졌다고 볼 수 없어 제2조 제4항을 적용할 수 없다. -/
def «2018두33449-2» : Facts := { date := 20121130, type := some .multistep, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some true }

/-- 2016두30132-1 (선고 20191224). 데카임모빌리언은 독일 투자법에 따라 펀드 자산을 자기 명의로 소유·처분하고 배당을 받은 회사의 경영상 의사결정을 하는 등 펀드와 함께 하나의 집합투자기구로 기능하였고, 배당소득을 타인에게 이전할 법적·계약상 의무 없이 사용·수익권을 향유하였으므로 수익적 소유자로서 5% 제한세율이 적용되어야 한다. 15% 제한세율을 적용한 처분을 위법하다고 본 원심을 유지하 -/
def «2016두30132-1» : Facts := { date := 20191224, type := some .attribution, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2016두35212-1 (선고 20191224). 원고는 독일 투자법에 따라 펀드 자산을 자기 명의로 소유·처분하고 배당 지급 회사의 경영상 의사결정을 하는 등 펀드와 함께 하나의 집합투자기구로 기능하였고, 배당소득을 타인에게 이전할 법적·계약상 의무 없이 사용·수익권을 향유한 수익적 소유자이므로 5% 제한세율이 적용되어야 한다. 원심의 이유 설시(펀드가 외국법인이 아님)는 적절하지 않으나 처분이 위법하다 -/
def «2016두35212-1» : Facts := { date := 20191224, type := some .attribution, bySubstance := some true, gap := some false, specificRule := some false }

/-- 2017두41313-1 (선고 20220825). 주주들이 부동산 양도에 따른 법인세를 줄이려고 사업 목적이 다른 원고를 인수하여 분할과 합병을 하였고, 법인세 회피 외 사업상 필요 등 합리적 이유가 없으며 양도와 분할·합병의 시간적 간격도 짧으므로 제14조 제3항을 적용하여 거래를 재구성할 수 있다고 본 원심을 수긍하였다. -/
def «2017두41313-1» : Facts := { date := 20081008, type := some .multistep, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some true }

/-- 2017두41313-2 (선고 20220825). 상고심에서 처음 제기된 새로운 주장이어서 적법한 상고이유가 되지 못하고, 나아가 보더라도 납세의무자가 원고라는 원심 판단에 잘못이 없다고 하였다. -/
def «2017두41313-2» : Facts := { date := 20081028, type := some .attribution, bySubstance := some false, specificRule := some false, gap := some false }

/-- 2020두37857-1 (선고 20231130). 우선주약정은 출자계약과 별도로 체결되어 사업양도대금에 영향이 없고, 특수관계 없는 Nortel이 원고의 사업 협력 유인을 위해 체결한 것으로 사업목적이 뚜렷하며, 사업양도대가는 가치평가액을 상회하여 적정하고, 감자는 상법상 절차를 갖추어 이익잉여금으로 지급되었으므로 쟁점 금원은 수입배당금이다. 실질이 사업양도대금이라고 본 원심을 실질과세원칙 법리오해로 파기 -/
def «2020두37857-1» : Facts := { date := 20231130, type := some .content, bySubstance := some true, gap := some false, avoidance := some false, specificRule := some false }

/-- 2023두37896-1 (선고 20250327). 원고가 매수자금을 조달하고 매매대금을 수령하였으며 수수료가 분양가의 약 65%에 이르는 등 수수료의 실질은 토지 양도차익으로 원고가 실질귀속자라고 볼 여지가 충분하고, 우회거래로 비사업용 토지 양도소득 법인세를 회피하였으며 사업상 필요가 있더라도 농지법 위반의 불법적 목적에서 비롯된 이상 조세회피목적이 부인되지 않는다. 가장행위가 아니라는 이유만으로 처분을 -/
def «2023두37896-1» : Facts := { date := 20250327, type := some .multistep, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some true }

/-- 2022두67630-1 (선고 20250814). 신탁계약 다음 날 이전계약을 체결하고 대가가 10만 원에 불과하며 원고들이 언제든 위탁자 지위를 회복할 수 있고, 양수인들은 취득세를 내지 않았으며 원고들은 종합부동산세 등 부담을 면한 반면 양수인들에게 경제적 실질이나 유인이 없으므로, 위탁자 지위 양도는 오로지 조세회피 목적의 외관만 작출한 가장행위라고 본 원심을 수긍하였다. -/
def «2022두67630-1» : Facts := { date := 20210601, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true, specificRule := some false }

/-- 2026두30111-3 (선고 20260716). 소외인이 상당 기간 원고의 운영수익 등을 부당하게 유출하였다는 사정만으로는 원고의 소득·수익·거래 등 과세대상이 소외인에게 실질적으로 귀속되었다고 볼 수 없다는 원심을 수긍하였다. -/
def «2026두30111-3» : Facts := { date := 20260716, type := some .attribution, bySubstance := some false, gap := some false, specificRule := some false }

theorem «2012두28636-1_ok» : calibrated «2012두28636-1» = unlawful := by decide
theorem «2013두21373-1_ok» : calibrated «2013두21373-1» = lawful := by decide
theorem «2013두21373-2_fail» : calibrated «2013두21373-2» ≠ lawful := by decide
theorem «2014두40166-1_ok» : calibrated «2014두40166-1» = lawful := by decide
theorem «2010두1385-1_fail» : calibrated «2010두1385-1» ≠ lawful := by decide
theorem «2013두25399-1_fail» : calibrated «2013두25399-1» ≠ undetermined := by decide
theorem «2014두335-1_fail» : calibrated «2014두335-1» ≠ undetermined := by decide
theorem «2011두26046-1_ok» : calibrated «2011두26046-1» = unlawful := by decide
theorem «2015두2451-1_ok» : calibrated «2015두2451-1» = unlawful := by decide
theorem «2015두52098-1_ok» : calibrated «2015두52098-1» = lawful := by decide
theorem «2013두23317-1_ok» : calibrated «2013두23317-1» = lawful := by decide
theorem «2013두23317-2_ok» : calibrated «2013두23317-2» = lawful := by decide
theorem «2015두2611-1_ok» : calibrated «2015두2611-1» = lawful := by decide
theorem «2015두46963-1_ok» : calibrated «2015두46963-1» = lawful := by decide
theorem «2016두51511-2_ok» : calibrated «2016두51511-2» = unlawful := by decide
theorem «2015두49320-1_ok» : calibrated «2015두49320-1» = unlawful := by decide
theorem «2014두13706-1_ok» : calibrated «2014두13706-1» = unlawful := by decide
theorem «2015두55134-1_ok» : calibrated «2015두55134-1» = lawful := by decide
theorem «2015두55134-2_ok» : calibrated «2015두55134-2» = lawful := by decide
theorem «2017두44879-1_ok» : calibrated «2017두44879-1» = lawful := by decide
theorem «2015두53084-1_ok» : calibrated «2015두53084-1» = unlawful := by decide
theorem «2017두57516-1_ok» : calibrated «2017두57516-1» = unlawful := by decide
theorem «2017두59253-1_ok» : calibrated «2017두59253-1» = lawful := by decide
theorem «2017두59253-2_ok» : calibrated «2017두59253-2» = lawful := by decide
theorem «2017두59253-4_ok» : calibrated «2017두59253-4» = lawful := by decide
theorem «2017두58236-1_ok» : calibrated «2017두58236-1» = unlawful := by decide
theorem «2018두35025-1_ok» : calibrated «2018두35025-1» = unlawful := by decide
theorem «2015두46239-1_ok» : calibrated «2015두46239-1» = unlawful := by decide
theorem «2016두51696-2_ok» : calibrated «2016두51696-2» = unlawful := by decide
theorem «2017두33008-1_ok» : calibrated «2017두33008-1» = unlawful := by decide
theorem «2018두38376-1_ok» : calibrated «2018두38376-1» = unlawful := by decide
theorem «2018두128-1_ok» : calibrated «2018두128-1» = lawful := by decide
theorem «2018두128-4_ok» : calibrated «2018두128-4» = lawful := by decide
theorem «2018두128-6_ok» : calibrated «2018두128-6» = lawful := by decide
theorem «2016두42883-1_ok» : calibrated «2016두42883-1» = lawful := by decide
theorem «2016두59546-1_ok» : calibrated «2016두59546-1» = unlawful := by decide
theorem «2017두55268-2_ok» : calibrated «2017두55268-2» = unlawful := by decide
theorem «2017두57899-2_ok» : calibrated «2017두57899-2» = unlawful := by decide
theorem «2016두841-2_ok» : calibrated «2016두841-2» = lawful := by decide
theorem «2016두841-3_ok» : calibrated «2016두841-3» = unlawful := by decide
theorem «2016두865-2_ok» : calibrated «2016두865-2» = unlawful := by decide
theorem «2018두33449-2_ok» : calibrated «2018두33449-2» = unlawful := by decide
theorem «2016두30132-1_ok» : calibrated «2016두30132-1» = unlawful := by decide
theorem «2016두35212-1_ok» : calibrated «2016두35212-1» = unlawful := by decide
theorem «2017두41313-1_ok» : calibrated «2017두41313-1» = lawful := by decide
theorem «2017두41313-2_ok» : calibrated «2017두41313-2» = lawful := by decide
theorem «2020두37857-1_ok» : calibrated «2020두37857-1» = unlawful := by decide
theorem «2023두37896-1_ok» : calibrated «2023두37896-1» = lawful := by decide
theorem «2022두67630-1_ok» : calibrated «2022두67630-1» = lawful := by decide
theorem «2026두30111-3_ok» : calibrated «2026두30111-3» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두28636-1_literal» : literal «2012두28636-1» = unlawful := by decide
theorem «2013두21373-1_literal» : literal «2013두21373-1» = lawful := by decide
theorem «2013두21373-2_literal_fails» : literal «2013두21373-2» ≠ lawful := by decide
theorem «2014두40166-1_literal» : literal «2014두40166-1» = lawful := by decide
theorem «2010두1385-1_literal_fails» : literal «2010두1385-1» ≠ lawful := by decide
theorem «2013두25399-1_literal_fails» : literal «2013두25399-1» ≠ undetermined := by decide
theorem «2014두335-1_literal_fails» : literal «2014두335-1» ≠ undetermined := by decide
theorem «2011두26046-1_literal» : literal «2011두26046-1» = unlawful := by decide
theorem «2015두2451-1_literal» : literal «2015두2451-1» = unlawful := by decide
theorem «2015두52098-1_literal» : literal «2015두52098-1» = lawful := by decide
theorem «2013두23317-1_literal» : literal «2013두23317-1» = lawful := by decide
theorem «2013두23317-2_literal» : literal «2013두23317-2» = lawful := by decide
theorem «2015두2611-1_literal» : literal «2015두2611-1» = lawful := by decide
theorem «2015두46963-1_literal» : literal «2015두46963-1» = lawful := by decide
theorem «2016두51511-2_literal» : literal «2016두51511-2» = unlawful := by decide
theorem «2015두49320-1_literal» : literal «2015두49320-1» = unlawful := by decide
theorem «2014두13706-1_literal» : literal «2014두13706-1» = unlawful := by decide
theorem «2015두55134-1_literal» : literal «2015두55134-1» = lawful := by decide
theorem «2015두55134-2_literal» : literal «2015두55134-2» = lawful := by decide
theorem «2017두44879-1_literal» : literal «2017두44879-1» = lawful := by decide
theorem «2015두53084-1_literal» : literal «2015두53084-1» = unlawful := by decide
theorem «2017두57516-1_literal» : literal «2017두57516-1» = unlawful := by decide
theorem «2017두59253-1_literal» : literal «2017두59253-1» = lawful := by decide
theorem «2017두59253-2_literal» : literal «2017두59253-2» = lawful := by decide
theorem «2017두59253-4_literal» : literal «2017두59253-4» = lawful := by decide
theorem «2017두58236-1_literal» : literal «2017두58236-1» = unlawful := by decide
theorem «2018두35025-1_literal» : literal «2018두35025-1» = unlawful := by decide
theorem «2015두46239-1_literal» : literal «2015두46239-1» = unlawful := by decide
theorem «2016두51696-2_literal» : literal «2016두51696-2» = unlawful := by decide
theorem «2017두33008-1_literal» : literal «2017두33008-1» = unlawful := by decide
theorem «2018두38376-1_literal» : literal «2018두38376-1» = unlawful := by decide
theorem «2018두128-1_literal» : literal «2018두128-1» = lawful := by decide
theorem «2018두128-4_literal» : literal «2018두128-4» = lawful := by decide
theorem «2018두128-6_literal» : literal «2018두128-6» = lawful := by decide
theorem «2016두42883-1_literal» : literal «2016두42883-1» = lawful := by decide
theorem «2016두59546-1_literal» : literal «2016두59546-1» = unlawful := by decide
theorem «2017두55268-2_literal» : literal «2017두55268-2» = unlawful := by decide
theorem «2017두57899-2_literal» : literal «2017두57899-2» = unlawful := by decide
theorem «2016두841-2_literal» : literal «2016두841-2» = lawful := by decide
theorem «2016두841-3_literal_fails» : literal «2016두841-3» ≠ unlawful := by decide
theorem «2016두865-2_literal_fails» : literal «2016두865-2» ≠ unlawful := by decide
theorem «2018두33449-2_literal» : literal «2018두33449-2» = unlawful := by decide
theorem «2016두30132-1_literal» : literal «2016두30132-1» = unlawful := by decide
theorem «2016두35212-1_literal» : literal «2016두35212-1» = unlawful := by decide
theorem «2017두41313-1_literal» : literal «2017두41313-1» = lawful := by decide
theorem «2017두41313-2_literal» : literal «2017두41313-2» = lawful := by decide
theorem «2020두37857-1_literal» : literal «2020두37857-1» = unlawful := by decide
theorem «2023두37896-1_literal» : literal «2023두37896-1» = lawful := by decide
theorem «2022두67630-1_literal» : literal «2022두67630-1» = lawful := by decide
theorem «2026두30111-3_literal» : literal «2026두30111-3» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두28636-1", «2012두28636-1», unlawful),
  ("2013두21373-1", «2013두21373-1», lawful),
  ("2013두21373-2", «2013두21373-2», lawful),
  ("2014두40166-1", «2014두40166-1», lawful),
  ("2010두1385-1", «2010두1385-1», lawful),
  ("2013두25399-1", «2013두25399-1», undetermined),
  ("2014두335-1", «2014두335-1», undetermined),
  ("2011두26046-1", «2011두26046-1», unlawful),
  ("2015두2451-1", «2015두2451-1», unlawful),
  ("2015두52098-1", «2015두52098-1», lawful),
  ("2013두23317-1", «2013두23317-1», lawful),
  ("2013두23317-2", «2013두23317-2», lawful),
  ("2015두2611-1", «2015두2611-1», lawful),
  ("2015두46963-1", «2015두46963-1», lawful),
  ("2016두51511-2", «2016두51511-2», unlawful),
  ("2015두49320-1", «2015두49320-1», unlawful),
  ("2014두13706-1", «2014두13706-1», unlawful),
  ("2015두55134-1", «2015두55134-1», lawful),
  ("2015두55134-2", «2015두55134-2», lawful),
  ("2017두44879-1", «2017두44879-1», lawful),
  ("2015두53084-1", «2015두53084-1», unlawful),
  ("2017두57516-1", «2017두57516-1», unlawful),
  ("2017두59253-1", «2017두59253-1», lawful),
  ("2017두59253-2", «2017두59253-2», lawful),
  ("2017두59253-4", «2017두59253-4», lawful),
  ("2017두58236-1", «2017두58236-1», unlawful),
  ("2018두35025-1", «2018두35025-1», unlawful),
  ("2015두46239-1", «2015두46239-1», unlawful),
  ("2016두51696-2", «2016두51696-2», unlawful),
  ("2017두33008-1", «2017두33008-1», unlawful),
  ("2018두38376-1", «2018두38376-1», unlawful),
  ("2018두128-1", «2018두128-1», lawful),
  ("2018두128-4", «2018두128-4», lawful),
  ("2018두128-6", «2018두128-6», lawful),
  ("2016두42883-1", «2016두42883-1», lawful),
  ("2016두59546-1", «2016두59546-1», unlawful),
  ("2017두55268-2", «2017두55268-2», unlawful),
  ("2017두57899-2", «2017두57899-2», unlawful),
  ("2016두841-2", «2016두841-2», lawful),
  ("2016두841-3", «2016두841-3», unlawful),
  ("2016두865-2", «2016두865-2», unlawful),
  ("2018두33449-2", «2018두33449-2», unlawful),
  ("2016두30132-1", «2016두30132-1», unlawful),
  ("2016두35212-1", «2016두35212-1», unlawful),
  ("2017두41313-1", «2017두41313-1», lawful),
  ("2017두41313-2", «2017두41313-2», lawful),
  ("2020두37857-1", «2020두37857-1», unlawful),
  ("2023두37896-1", «2023두37896-1», lawful),
  ("2022두67630-1", «2022두67630-1», lawful),
  ("2026두30111-3", «2026두30111-3», lawful)
]

end VJK.NTS.Substance.Validation
