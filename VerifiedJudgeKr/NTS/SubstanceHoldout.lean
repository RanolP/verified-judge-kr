import VerifiedJudgeKr.NTS.Substance

/-!
# 실질과세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts14/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Substance.Holdout

open Verdict

/-- 78누389-1 (선고 19781213). 소외 오태환이 영업장을 실제 경영하였고 원고는 형식상 허가명의자에 불과하다. 구 입장세법 제5조의 경영자는 실질적 경영자를 뜻하는 것이 국세기본법 제14조 실질과세 원칙에 부합하므로 명의자인 원고에 대한 입장세 부과는 위법하다는 원심을 지지하고 피고 상고를 기각하였다. -/
def «78누389-1» : Facts := { date := 19781213, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some true }

/-- 79누383-1 (선고 19800311). 원고는 주주가 아님에도 소외인이 임의로 주주로 꾸민 것이라는 원심 인정사실에 따라, 진정한 주주가 아닌 원고에게 주주로서의 부담을 지울 수 없으므로 부과처분이 위법하다는 원심을 지지하였다. -/
def «79누383-1» : Facts := { date := 19800311, type := some .attribution, bySubstance := some false, gap := some true }

/-- 80누545-1 (선고 19810609). 임야는 종중 소유로 원고에게 명의신탁된 것이고 종중 결의로 매각되었으므로 양도 주체 및 납세의무자는 종중이다. 대외적으로 원고 소유라는 전제에서 원고에 대한 과세를 정당하다고 본 원심은 실질과세 법리를 오해하였다며 파기환송하였다. -/
def «80누545-1» : Facts := { date := 19770905, type := some .attribution, bySubstance := some false, gap := some true }

/-- 82누232-1 (선고 19830222). 명의수탁자들 지분의 매매는 대가나 이익 없이 종중 결의에 따라 등기명의만 옮긴 형식상 거래명목에 불과하고 실질은 자산양도도 양도수익도 아니므로 과세처분이 위법하다는 원심을 지지하였다. 명의신탁은 신탁법상 신탁이 아니라며 이를 전제로 한 피고 상고논지도 배척하였다. -/
def «82누232-1» : Facts := { date := 19761206, type := some .content, bySubstance := some false, gap := some true }

/-- 83누91-1 (선고 19830426). 원고 명의 등기는 매도인 유상현의 건축허가 편의를 위한 것이고 매매는 계약금만 지급된 상태에서 합의해제되었으므로 원고가 대지와 건물을 취득·양도한 것으로 볼 수 없다는 원심을 지지하고 피고 상고를 기각하였다. -/
def «83누91-1» : Facts := { date := 19800413, type := some .content, bySubstance := some false, gap := some true }

/-- 82누319-1 (선고 19830712). 원고는 교환계약에 따라 공유지분을 소외인들에게 이전하기로 하였고, 실질적 소유자인 소외인들이 이를 제3자에게 양도하면서 원고 명의에서 직접 이전등기한 것이므로 원고는 등기부상 명의자에 불과하다. 원고에 대한 양도소득세 부과는 실질과세 원칙에 위배된다는 원심을 지지하였다. -/
def «82누319-1» : Facts := { date := 19761231, type := some .attribution, bySubstance := some false, gap := some true }

/-- 82누33-1 (선고 19830726). 사업자등록은 원고 명의였으나 원고와 소외 2인이 각 1,500만원씩 출자하여 공동경영한 사업이라는 원심 사실인정을 지지하였다. 이에 따라 원고 몫으로 안분한 소득에 대해서만 과세할 수 있다는 원심의 전제는 유지되었다. -/
def «82누33-1» : Facts := { date := 19781231, type := some .attribution, bySubstance := some false, gap := some true }

/-- 82누33-2 (선고 19830726). 원고 명의 확정신고·납부에 의한 기납부세액은 특단의 사정이 없는 한 3인이 공동으로 부담할 세액이므로 원고 세액에서 공제할 것은 원고 몫으로 안분된 기납부세액뿐이다. 기납부세액 전액을 공제한 원심은 이유불비의 위법이 있다며 피고 패소부분을 파기환송하였다. -/
def «82누33-2» : Facts := { date := 19781231, type := some .attribution, bySubstance := some true, gap := some true }

/-- 83누244-1 (선고 19831227). 토지는 4인 공동명의이나 원고가 자금을 차용하여 건축·분양하였고 나머지 3인은 군복무·대학재학 중으로 사업수행능력이 없었으므로 원고의 단독사업이며 원고가 실질적 소득자라는 원심을 지지하였다. 공동사업을 전제로 한 소득세법 제56조 제3항 해석 위반 주장도 배척하였다. -/
def «83누244-1» : Facts := { date := 19831227, type := some .attribution, bySubstance := some true, gap := some true }

/-- 83누106-2 (선고 19840214). 실질과세 원칙상 기준시가에 의한 양도차액은 실지양도가액 범위를 넘을 수 없으므로, 원고가 실지양도가액이 훨씬 적다고 주장하는 이상 이를 심리하지 않은 원심은 법리오해·심리미진이라며 파기환송하였다. -/
def «83누106-2» : Facts := { date := 19801231, type := some .content, bySubstance := some false }

/-- 83누531-1 (선고 19840327). 부동산은 조기현이 담보 목적으로 원고 등 3인 명의로 신탁등기했다가 처분한 것이고 원고는 아무런 대가나 이익을 받지 않았으므로 실제 소유자이자 양도주체는 조기현이다. 원고에 대한 양도소득세 부과는 실질과세 원칙에 위배된다는 원심을 지지하였다. -/
def «83누531-1» : Facts := { date := 19840327, type := some .attribution, bySubstance := some false, gap := some true }

/-- 83누633-1 (선고 19840410). 과세관청은 매매대금을 원고가 사용할 것이 확실하다는 사정을 들어 원고를 실질적 귀속자로 보았으나, 실질과세 원칙은 소유명의자와 사실상 소유자가 다른 경우에 적용되는 것이고 부재자 재산관리인은 어떠한 경우에도 소유자가 될 수 없다. 원고에 대한 과세가 위법하다는 원심을 지지하였다. -/
def «83누633-1» : Facts := { date := 19790605, type := some .attribution, bySubstance := some true, gap := some false }

/-- 83누693-1 (선고 19840424). 원고가 예정신고·확정신고를 하지 않았음을 자인하므로 구 소득세법 규정에 따라 기준시가로 양도차익을 계산한 처분은 적법하다. 기준시가는 실지거래가액 원칙의 보충으로서 실지거래상황을 토대로 산출된 것이어서 실질과세 원칙에 반하지 않는다며 원심을 지지하였다. -/
def «83누693-1» : Facts := { date := 19840424, type := some .content, bySubstance := some false, gap := some false, specificRule := some true }

/-- 84누2-1 (선고 19840925). 과세처분 위법 여부는 정당세액 초과 여부로 판단하고 당사자는 변론종결시까지 자료를 제출할 수 있으므로, 취소소송에서 실지거래가액이 판명되면 그에 따라 세액을 산출해야 하며 이는 실질과세 원칙에도 합당하다. 신고기간 후의 매매계약서 등을 심리하지 않고 기준시가 과세를 적법하다고 한 원심을 법리오해·심리미진으로 파기환송하였다. -/
def «84누2-1» : Facts := { date := 19840925, type := some .content, bySubstance := some false }

/-- 84누457-1 (선고 19840925). 기준시가에 의한 양도차익 48,553,772원이 확정된 실제 양도가액 35,373,000원을 초과하므로 실제 양도가액을 넘는 금액을 기초로 한 처분은 그 한도에서 실질과세 원칙에 반하여 위법하다는 원심을 지지하였다. -/
def «84누457-1» : Facts := { date := 19840925, type := some .content, bySubstance := some false, gap := some true }

/-- 84누468-1 (선고 19841023). 시가표준액에 의한 양도차익 1,836,000원이 확정된 실지양도가액 335,500원을 초과하므로 실지양도가액을 넘는 금액을 기초로 한 부과처분은 그 한도에서 실질과세 원칙에 반하여 위법하다는 원심을 지지하였다. -/
def «84누468-1» : Facts := { date := 19841023, type := some .content, bySubstance := some false, gap := some true }

/-- 84누339-1 (선고 19841211). 원고가 매매계약서·판결 등 실지거래가액 증빙을 제출했음에도 그 신빙성을 심리하지 않고 기준시가 과세를 적법하다고 한 원심은 법리오해·심리미진이라며 파기환송하였다. 취소소송에서 실지거래가액이 판명되면 실질과세 원칙상 그에 따라 세액을 산정해야 한다. -/
def «84누339-1» : Facts := { date := 19841211, type := some .content, bySubstance := some false }

/-- 84누505-1 (선고 19841211). 소득 귀속이 명목뿐이고 사실상 소득을 얻은 자가 따로 있다는 점은 이를 주장하는 자에게 입증책임이 있는데, 명의신탁 주장을 인정할 증거가 없다는 원심 판단을 지지하였다. -/
def «84누505-1» : Facts := { date := 19841211, type := some .attribution, bySubstance := some false, gap := some false }

/-- 84누505-2 (선고 19841211). 원고와 소외인은 균등지분으로 공유하기로 하고 지분등기를 마쳤으므로 출자금 부담비율이 달라도 원고는 그 지분 범위 내에서 명의상·실질상 소득 귀속자라며 원고 주장을 배척하였다. -/
def «84누505-2» : Facts := { date := 19841211, type := some .attribution, bySubstance := some false, gap := some false }

/-- 86누161-1 (선고 19860624). 원고가 1982.12.30 매도하고 1983.1.30 잔금을 받은 사실이 인정되므로 실질과세 원칙상 잔금지급일을 양도시기로 하여 그 당시 기준시가로 양도가액을 산정한 원심을 지지하였다. 등기원인일 기준의 피고 처분은 그 한도에서 위법하다. -/
def «86누161-1» : Facts := { date := 19830130, type := some .content, bySubstance := some false, gap := some true }

/-- 85누415-1 (선고 19860819). 부동산소개소를 경영하던 권태균 등이 투기 전매를 하면서 종업원인 원고 명의를 빌려 등기해 두었다가 전매한 것이므로 실질적 양도인은 권태균 등이다. 명목상 거래귀속자인 원고에 대한 양도소득세 부과는 위법하다는 원심을 지지하였다. -/
def «85누415-1» : Facts := { date := 19860819, type := some .attribution, bySubstance := some false, gap := some true, avoidance := some true }

/-- 86누711-1 (선고 19870324). 임의경매는 양도에 해당하고 양도소득의 대상인 경락대금은 물건 소유자에게 귀속되므로 물상보증인은 국세기본법 제14조 제1항의 명의자에 불과하지 않다. 구상권 행사가 사실상 불능이라도 양도소득 성립에 영향이 없다며 과세를 적법하다고 본 원심을 지지하였다. -/
def «86누711-1» : Facts := { date := 19870324, type := some .attribution, bySubstance := some false, gap := some false }

/-- 86누602-1 (선고 19870512). 원고가 동생 고수웅 명의를 빌려 또순이식당을 개점하고 자기 책임과 계산으로 경영하였다는 원심 사실인정을 지지하고, 명의자인 동생이 경영하였다는 원고 주장을 배척하였다. 사실상 귀속자인 원고에 대한 부가가치세 부과는 적법하다. -/
def «86누602-1» : Facts := { date := 19870512, type := some .attribution, bySubstance := some true, gap := some true }

/-- 87누476-1 (선고 19870922). 임의경매는 양도에 해당하고 양도인은 물상보증인이며 경락대금은 소유자인 물상보증인의 양도소득으로 귀속되므로 국세기본법 제14조 제1항의 명의자에 불과하다고 할 수 없다는 종전 판례를 유지하고 과세를 적법하다고 본 원심을 지지하였다. -/
def «87누476-1» : Facts := { date := 19870922, type := some .attribution, bySubstance := some false, gap := some false }

/-- 87누362-1 (선고 19871110). 석공사는 서울합성 명의로 시공되었으나 원고가 명의만 빌려 자기 책임과 계산으로 시공하였으므로 실질상 거래주체인 원고에 대한 부가가치세 부과는 적법하다. 소득세법 제7조 제1항 단서 및 시행령 제21조 제1호는 면허 건설업에서 명의자에게도 과세할 수 있다는 취지일 뿐 실질귀속자 과세를 금지하는 것이 아니라며 원고 주장을 배척하였다. -/
def «87누362-1» : Facts := { date := 19871110, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some false }

/-- 87누554-1 (선고 19871110). 원고와 최관용은 대지의 일부씩을 특정 매수하고 분필 제한 때문에 편의상 공유등기를 한 것이어서 상호명의신탁 관계이다. 최관용 특정부분을 김종남에게 양도하여 소득을 얻은 자는 최관용이므로 명의수탁자에 불과한 원고에 대한 양도소득세 부과는 실질과세 원칙에 위배된다는 원심을 지지하였다. -/
def «87누554-1» : Facts := { date := 19850117, type := some .attribution, bySubstance := some false, gap := some true }

/-- 88누25-1 (선고 19881213). 원고가 처 이중춘 명의로 사업자등록을 하고 동계수력을 실질 경영하면서 매출을 누락하고 허위 세금계산서로 매입세액을 부당공제받았다는 원심 사실인정을 지지하였다. 거래의 사실상 귀속자인 원고에 대한 부가가치세 부과는 실질과세 원칙상 적법하다. -/
def «88누25-1» : Facts := { date := 19850630, type := some .attribution, bySubstance := some true, gap := some true, avoidance := some true }

/-- 89누992-1 (선고 19900410). 원고는 실제 사업자인 소외인에게 자금을 대여하면서 담보로 원고 명의로 임대차계약과 사업자등록을 하게 한 것이므로 명의상 귀속자에 불과하다. 원고가 실제 사업자임을 전제로 한 부가가치세 부과처분을 취소한 원심을 지지하였다. -/
def «89누992-1» : Facts := { date := 19900410, type := some .attribution, bySubstance := some false, gap := some true }

/-- 89누7641-1 (선고 19900925). 원고가 1984.6.15 매도하고 1984.10.20 잔금을 받은 사실이 인정되므로 잔금지급일을 양도시기로 하여 그 당시 기준시가로 양도가액을 산정한 원심을 지지하였다. 등기원인일 기준 처분은 그 한도에서 실질과세 원칙상 위법하다. -/
def «89누7641-1» : Facts := { date := 19841020, type := some .content, bySubstance := some false, gap := some true }

/-- 89누657-2 (선고 19901023). 실질소유자와 등기명의자가 다른 경우 증여로 의제하되 조세회피 목적이 아닌 부득이한 사정이 있으면 예외인데, 그러한 사정에 관한 주장·입증이 없으므로 증여의제 적용은 정당하고 헌법 제23조나 실질과세 원칙에 위반되지 않는다며 원심을 지지하였다. -/
def «89누657-2» : Facts := { date := 19901023, type := some .attribution, bySubstance := some false, gap := some true, specificRule := some true }

/-- 88누10329-1 (선고 19910327). 토지 지분은 망 소외 1이 실질 소유자로 조합대표 명의로 명의신탁된 것이나, 수탁자의 상속인이 신탁자의 위임·승낙 없이 임의로 양도하였으므로 양도주체는 수탁자 측이고 신탁자는 사실상 소득을 얻은 자가 아니다. 신탁자를 실질귀속자로 본 과세처분을 위법하다고 한 원심을 지지하였다. -/
def «88누10329-1» : Facts := { date := 19910327, type := some .attribution, bySubstance := some true, gap := some false }

/-- 90누7838-1 (선고 19910625). 피상속인이 사망 1년 9개월 전 부동산을 매도하고 매수인이 원고 1과의 형식상 공동명의로 사업자등록·건축허가를 받아 단독으로 아파트를 지었으며 잔금도 사망 전 지급되었으므로, 등기 명의가 남아 있어도 상속재산에 포함할 수 없다는 원심을 지지하였다. -/
def «90누7838-1» : Facts := { date := 19910625, type := some .attribution, bySubstance := some false, gap := some true }

/-- 91누13571-3 (선고 19920922). 가장행위·조세회피행위의 요건에 대한 주장·입증책임은 피고에게 있는데 이를 다하지 못하였다. 또한 실질과세 원칙에 의해 거래의 법형식을 부인하려면 법률에 개별·구체적 부인규정이 있어야 하므로 법인세법 제20조 및 시행령 제46조 제2항의 요건에 해당해야만 부인할 수 있다며 피고의 심리미진 주장을 배척하였다. -/
def «91누13571-3» : Facts := { date := 19870907, type := some .multistep, bySubstance := some true, specificRule := some false }

/-- 92누11886-2 (선고 19921009). 기준시가에 의한 양도차익이 실지양도가액을 넘으면 실질과세 원칙상 실지양도가액을 한도로 하여야 하는데, 원고가 실지양도가액이 1,890만원 또는 1,700만원에 불과하다고 주장함에도 이를 심리하지 않은 원심은 법리오해·심리미진이라며 파기환송하였다. -/
def «92누11886-2» : Facts := { date := 19890627, type := some .content, bySubstance := some false }

/-- 93누517-2 (선고 19930924). 원심은 피고가 형 소외 4에게 증여세를 부과·징수한 이상 원고에게 양도소득세를 부과하는 것은 신의칙·금반언 위배라고 보았으나, 대법원은 증여세와 양도소득세는 과세요건별로 실질에 따라 독립적으로 납세의무자를 판단해야 하므로 실질 양도인인 명의신탁자 원고에 대한 과세가 당연하다며 피고 패소부분을 파기환송하였다. -/
def «93누517-2» : Facts := { date := 19850925, type := some .attribution, bySubstance := some true, gap := some true }

/-- 93누13667-1 (선고 19940308). 건축허가 형식이 단독주택이라도 구조·용도 등 객관적 현황이 다세대주택과 실질내용이 같다면 공동주택으로 보아 세대당 85㎡ 이하인 경우 국민주택으로 부가가치세를 면제해야 한다. 실질을 심리하지 않고 연면적 기준으로 국민주택이 아니라고 본 원심을 파기환송하였다. -/
def «93누13667-1» : Facts := { date := 19940308, type := some .content, bySubstance := some false }

/-- 94누6840-1 (선고 19941209). 교환은 유상이전으로서 양도에 해당하고, 원고 주장과 같은 점거자 소유권 행사 약정이나 은행의 시효취득을 인정할 증거가 없으며 원고는 은행에 시효취득을 주장할 수 없으므로 실질적 유상양도가 아니라는 원고 주장을 배척한 원심을 지지하였다. -/
def «94누6840-1» : Facts := { date := 19941209, type := some .content, bySubstance := some false, gap := some false }

/-- 94누6840-3 (선고 19941209). 기준시가 양도차익은 실질과세 원칙상 실지양도가액을 넘을 수 없으나, 실지양도가액은 계약서 등으로 객관적으로 인식되는 대가를 말하고 소급감정가액이 아니다. 시가감정·정산이 없는 단순 교환은 실지거래가액을 파악할 수 없으므로 교환취득 토지 시가를 심리하지 않은 원심에 위법이 없다고 보았다. -/
def «94누6840-3» : Facts := { date := 19941209, type := some .content, bySubstance := some false, gap := some false }

/-- 94누1234-1 (선고 19950112). 경락대금 완납 전 영업양도계약이 합의해제되어 부동산 소유권은 등기와 관계없이 소외 1에게 복귀하였고, 경매로 인한 소득은 소외 1에게 사실상 귀속되므로 원고에 대한 양도소득세 부과는 실질과세 원칙에 위반된다는 원심 결론을 지지하였다. 다만 경락대금이 소외 1의 채권자에게 배당되었다는 원심 이유는 적절하지 않다고 지적하였다. -/
def «94누1234-1» : Facts := { date := 19881104, type := some .attribution, bySubstance := some false, gap := some true }

/-- 94누13152-1 (선고 19950411). 원심은 원고 명의 등기와 대금 절반 이상이 원고측에 입금된 점을 들어 명의대여 주장을 배척하였으나, 대금을 원고측과 소외 3측이 엇비슷하게 나눈 이상 경위를 더 심리하여 납세의무자가 누구인지 또는 분담이 타당한지를 확정했어야 한다며 채증법칙 위배·실질과세 법리오해로 파기환송하였다. -/
def «94누13152-1» : Facts := { date := 19950411, type := some .attribution, bySubstance := some false }

/-- 94누8884-1 (선고 19951110). 원고 등 4인이 출자·이익분배비율을 정해 공동경영하고 편의상 원고 명의로 사업자등록한 것이므로 공동사업이며, 소외 1에게 사업을 양도한 형식은 실질상 원고의 공동사업 탈퇴에 불과하다. 탈퇴시 받은 재산 중 출자금 초과액만 과세대상인데, 대외적 효과가 원고에게 귀속된다는 이유만으로 사업양도 전체를 원고 사업소득으로 본 원심을 파기환송하였다. -/
def «94누8884-1» : Facts := { date := 19900501, type := some .content, bySubstance := some false, gap := some true }

/-- 95누13838-1 (선고 19960326). 원심은 주식 처분 대신 회사 영업재산을 매각하고 잔여재산을 학교법인이 받아 교육사업에 충당한 일련의 행위를 학교법인의 기본재산 양도와 같다고 보았으나, 대법원은 영업재산 양도소득은 청산 중인 주식회사에 귀속되고 주식 전부 소유나 수익사업체라는 사정만으로 학교법인에 귀속되지 않는다며 원심을 파기환송하였다. -/
def «95누13838-1» : Facts := { date := 19900326, type := some .attribution, bySubstance := some false, gap := some false }

/-- 96누617-1 (선고 19961210). 원심은 도급계약서·합의서 등을 근거로 수급인을 동산으로 보아 처분을 위법하다고 했으나, 대법원은 사실상 수급인·시공자로서 공사대금을 수령한 경남이 실제 공급자이고, 원고는 세금계산서 교부 당시 이를 알았거나 알지 못한 데 과실이 있으므로 매입세액을 공제할 수 없다며 원심을 파기환송하였다. -/
def «96누617-1» : Facts := { date := 19900325, type := some .attribution, bySubstance := some true, gap := some true, specificRule := some true }

/-- 96누860-2 (선고 19970211). 구 소득세법 규정은 기준시가 과세원칙으로 전환한 것으로 실질과세원칙의 예외이나, 헌법상 실질적 조세법률주의·과잉금지원칙상 기준시가 양도차익은 실지양도가액을 넘을 수 없다. 감정차액을 기부한 교환은 저가양도로서 취득 토지 감정가액이 실지양도가액이 되므로 이를 심리하지 않고 처분을 적법하다고 한 원심을 파기환송하였다. -/
def «96누860-2» : Facts := { date := 19911119, type := some .content, bySubstance := some false, specificRule := some true }

/-- 96누6387-1 (선고 19971010). 원고가 1/3 지분을 소외 1에게 명의신탁하였다가 2/3 지분을 모두 양도하고 각자 명의로 분리 신고·납부하였으나, 피고가 명의신탁을 확인하여 양도차익 전부를 원고에게 귀속시키고 수탁자 명의 신고분에 대한 예정신고납부세액공제를 배제하고 가산세를 부과한 처분이 적법하다는 원심을 지지하였다. -/
def «96누6387-1» : Facts := { date := 19921130, type := some .attribution, bySubstance := some true, gap := some true }

/-- 98두7084-1 (선고 19991126). 원심은 원고 종중이 경락대금 일부를 회수하였으므로 양도소득이 신탁자에게 환원되었다고 보아 원고를 납세의무자로 판단하였다. 대법원은 회수금이 양도대가가 아니라 불법행위 손해배상으로서 가압류·소송·강제집행 등 강제적 방법으로 2년 이상 지나 추심한 것에 불과하여 양도소득이 환원된 것으로 볼 수 없다며 원심을 파기환송하였다. -/
def «98두7084-1» : Facts := { date := 19911030, type := some .attribution, bySubstance := some true, gap := some false }

theorem «78누389-1_ok» : calibrated «78누389-1» = unlawful := by decide
theorem «79누383-1_ok» : calibrated «79누383-1» = unlawful := by decide
theorem «80누545-1_ok» : calibrated «80누545-1» = unlawful := by decide
theorem «82누232-1_ok» : calibrated «82누232-1» = unlawful := by decide
theorem «83누91-1_ok» : calibrated «83누91-1» = unlawful := by decide
theorem «82누319-1_ok» : calibrated «82누319-1» = unlawful := by decide
theorem «82누33-1_ok» : calibrated «82누33-1» = unlawful := by decide
theorem «82누33-2_ok» : calibrated «82누33-2» = lawful := by decide
theorem «83누244-1_ok» : calibrated «83누244-1» = lawful := by decide
theorem «83누106-2_fail» : calibrated «83누106-2» ≠ undetermined := by decide
theorem «83누531-1_ok» : calibrated «83누531-1» = unlawful := by decide
theorem «83누633-1_ok» : calibrated «83누633-1» = unlawful := by decide
theorem «83누693-1_ok» : calibrated «83누693-1» = lawful := by decide
theorem «84누2-1_fail» : calibrated «84누2-1» ≠ undetermined := by decide
theorem «84누457-1_ok» : calibrated «84누457-1» = unlawful := by decide
theorem «84누468-1_ok» : calibrated «84누468-1» = unlawful := by decide
theorem «84누339-1_fail» : calibrated «84누339-1» ≠ undetermined := by decide
theorem «84누505-1_ok» : calibrated «84누505-1» = lawful := by decide
theorem «84누505-2_ok» : calibrated «84누505-2» = lawful := by decide
theorem «86누161-1_ok» : calibrated «86누161-1» = unlawful := by decide
theorem «85누415-1_ok» : calibrated «85누415-1» = unlawful := by decide
theorem «86누711-1_ok» : calibrated «86누711-1» = lawful := by decide
theorem «86누602-1_ok» : calibrated «86누602-1» = lawful := by decide
theorem «87누476-1_ok» : calibrated «87누476-1» = lawful := by decide
theorem «87누362-1_ok» : calibrated «87누362-1» = lawful := by decide
theorem «87누554-1_ok» : calibrated «87누554-1» = unlawful := by decide
theorem «88누25-1_ok» : calibrated «88누25-1» = lawful := by decide
theorem «89누992-1_ok» : calibrated «89누992-1» = unlawful := by decide
theorem «89누7641-1_ok» : calibrated «89누7641-1» = unlawful := by decide
theorem «89누657-2_fail» : calibrated «89누657-2» ≠ lawful := by decide
theorem «88누10329-1_ok» : calibrated «88누10329-1» = unlawful := by decide
theorem «90누7838-1_ok» : calibrated «90누7838-1» = unlawful := by decide
theorem «91누13571-3_ok» : calibrated «91누13571-3» = unlawful := by decide
theorem «92누11886-2_fail» : calibrated «92누11886-2» ≠ undetermined := by decide
theorem «93누517-2_ok» : calibrated «93누517-2» = lawful := by decide
theorem «93누13667-1_fail» : calibrated «93누13667-1» ≠ undetermined := by decide
theorem «94누6840-1_ok» : calibrated «94누6840-1» = lawful := by decide
theorem «94누6840-3_ok» : calibrated «94누6840-3» = lawful := by decide
theorem «94누1234-1_ok» : calibrated «94누1234-1» = unlawful := by decide
theorem «94누13152-1_fail» : calibrated «94누13152-1» ≠ undetermined := by decide
theorem «94누8884-1_ok» : calibrated «94누8884-1» = unlawful := by decide
theorem «95누13838-1_ok» : calibrated «95누13838-1» = lawful := by decide
theorem «96누617-1_ok» : calibrated «96누617-1» = lawful := by decide
theorem «96누860-2_fail» : calibrated «96누860-2» ≠ undetermined := by decide
theorem «96누6387-1_ok» : calibrated «96누6387-1» = lawful := by decide
theorem «98두7084-1_ok» : calibrated «98두7084-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누389-1_literal» : literal «78누389-1» = unlawful := by decide
theorem «79누383-1_literal» : literal «79누383-1» = unlawful := by decide
theorem «80누545-1_literal» : literal «80누545-1» = unlawful := by decide
theorem «82누232-1_literal» : literal «82누232-1» = unlawful := by decide
theorem «83누91-1_literal» : literal «83누91-1» = unlawful := by decide
theorem «82누319-1_literal» : literal «82누319-1» = unlawful := by decide
theorem «82누33-1_literal» : literal «82누33-1» = unlawful := by decide
theorem «82누33-2_literal» : literal «82누33-2» = lawful := by decide
theorem «83누244-1_literal» : literal «83누244-1» = lawful := by decide
theorem «83누106-2_literal_fails» : literal «83누106-2» ≠ undetermined := by decide
theorem «83누531-1_literal» : literal «83누531-1» = unlawful := by decide
theorem «83누633-1_literal» : literal «83누633-1» = unlawful := by decide
theorem «83누693-1_literal» : literal «83누693-1» = lawful := by decide
theorem «84누2-1_literal_fails» : literal «84누2-1» ≠ undetermined := by decide
theorem «84누457-1_literal» : literal «84누457-1» = unlawful := by decide
theorem «84누468-1_literal» : literal «84누468-1» = unlawful := by decide
theorem «84누339-1_literal_fails» : literal «84누339-1» ≠ undetermined := by decide
theorem «84누505-1_literal» : literal «84누505-1» = lawful := by decide
theorem «84누505-2_literal» : literal «84누505-2» = lawful := by decide
theorem «86누161-1_literal» : literal «86누161-1» = unlawful := by decide
theorem «85누415-1_literal» : literal «85누415-1» = unlawful := by decide
theorem «86누711-1_literal» : literal «86누711-1» = lawful := by decide
theorem «86누602-1_literal» : literal «86누602-1» = lawful := by decide
theorem «87누476-1_literal» : literal «87누476-1» = lawful := by decide
theorem «87누362-1_literal» : literal «87누362-1» = lawful := by decide
theorem «87누554-1_literal» : literal «87누554-1» = unlawful := by decide
theorem «88누25-1_literal» : literal «88누25-1» = lawful := by decide
theorem «89누992-1_literal» : literal «89누992-1» = unlawful := by decide
theorem «89누7641-1_literal» : literal «89누7641-1» = unlawful := by decide
theorem «89누657-2_literal_fails» : literal «89누657-2» ≠ lawful := by decide
theorem «88누10329-1_literal» : literal «88누10329-1» = unlawful := by decide
theorem «90누7838-1_literal» : literal «90누7838-1» = unlawful := by decide
theorem «91누13571-3_literal» : literal «91누13571-3» = unlawful := by decide
theorem «92누11886-2_literal_fails» : literal «92누11886-2» ≠ undetermined := by decide
theorem «93누517-2_literal» : literal «93누517-2» = lawful := by decide
theorem «93누13667-1_literal_fails» : literal «93누13667-1» ≠ undetermined := by decide
theorem «94누6840-1_literal» : literal «94누6840-1» = lawful := by decide
theorem «94누6840-3_literal» : literal «94누6840-3» = lawful := by decide
theorem «94누1234-1_literal» : literal «94누1234-1» = unlawful := by decide
theorem «94누13152-1_literal_fails» : literal «94누13152-1» ≠ undetermined := by decide
theorem «94누8884-1_literal» : literal «94누8884-1» = unlawful := by decide
theorem «95누13838-1_literal» : literal «95누13838-1» = lawful := by decide
theorem «96누617-1_literal» : literal «96누617-1» = lawful := by decide
theorem «96누860-2_literal_fails» : literal «96누860-2» ≠ undetermined := by decide
theorem «96누6387-1_literal» : literal «96누6387-1» = lawful := by decide
theorem «98두7084-1_literal» : literal «98두7084-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누389-1", «78누389-1», unlawful),
  ("79누383-1", «79누383-1», unlawful),
  ("80누545-1", «80누545-1», unlawful),
  ("82누232-1", «82누232-1», unlawful),
  ("83누91-1", «83누91-1», unlawful),
  ("82누319-1", «82누319-1», unlawful),
  ("82누33-1", «82누33-1», unlawful),
  ("82누33-2", «82누33-2», lawful),
  ("83누244-1", «83누244-1», lawful),
  ("83누106-2", «83누106-2», undetermined),
  ("83누531-1", «83누531-1», unlawful),
  ("83누633-1", «83누633-1», unlawful),
  ("83누693-1", «83누693-1», lawful),
  ("84누2-1", «84누2-1», undetermined),
  ("84누457-1", «84누457-1», unlawful),
  ("84누468-1", «84누468-1», unlawful),
  ("84누339-1", «84누339-1», undetermined),
  ("84누505-1", «84누505-1», lawful),
  ("84누505-2", «84누505-2», lawful),
  ("86누161-1", «86누161-1», unlawful),
  ("85누415-1", «85누415-1», unlawful),
  ("86누711-1", «86누711-1», lawful),
  ("86누602-1", «86누602-1», lawful),
  ("87누476-1", «87누476-1», lawful),
  ("87누362-1", «87누362-1», lawful),
  ("87누554-1", «87누554-1», unlawful),
  ("88누25-1", «88누25-1», lawful),
  ("89누992-1", «89누992-1», unlawful),
  ("89누7641-1", «89누7641-1», unlawful),
  ("89누657-2", «89누657-2», lawful),
  ("88누10329-1", «88누10329-1», unlawful),
  ("90누7838-1", «90누7838-1», unlawful),
  ("91누13571-3", «91누13571-3», unlawful),
  ("92누11886-2", «92누11886-2», undetermined),
  ("93누517-2", «93누517-2», lawful),
  ("93누13667-1", «93누13667-1», undetermined),
  ("94누6840-1", «94누6840-1», lawful),
  ("94누6840-3", «94누6840-3», lawful),
  ("94누1234-1", «94누1234-1», unlawful),
  ("94누13152-1", «94누13152-1», undetermined),
  ("94누8884-1", «94누8884-1», unlawful),
  ("95누13838-1", «95누13838-1», lawful),
  ("96누617-1", «96누617-1», lawful),
  ("96누860-2", «96누860-2», undetermined),
  ("96누6387-1", «96누6387-1», lawful),
  ("98두7084-1", «98두7084-1», unlawful)
]

end VJK.NTS.Substance.Holdout
