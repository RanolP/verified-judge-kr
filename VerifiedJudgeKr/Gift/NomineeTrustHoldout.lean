import VerifiedJudgeKr.Gift.NomineeTrust

/-!
# 명의신탁 증여의제 holdout 판례 (규칙 고정 후)

`scripts/gift45/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Gift.NomineeTrust.Holdout

open Verdict

/-- 78누396-1 (선고 19790116). 한용범이 동생들을 각성시킬 의도로 토지 명의를 원고와 합의하여 원고 앞으로 이전(1976.6.4 경작권 회수 후)했다가 1977.4.15 환원. 원심은 단순 명의신탁(수동신탁)은 신탁법상 신탁이 아니므로 신탁등기 없음을 이유로 구 상속세법 제32조의2 증여로 볼 수 없다고 판단했고 대법원이 지지. 원고에게 실질 이익이 없어 제34조의4 증여로도 볼 수 없다 -/
def «78누396-1» : Facts := { property := .realEstate }

/-- 85누313-1 (선고 19850723). 원심은 원고들 명의 토지 등기가 농지개혁법 위반으로 원인무효이고 원고들은 실질소유자도 아니라고 확정. 대법원은 원인무효 등기만으로 실질소유자가 명의자에게 증여한 것으로 볼 수 없다며 원심 지지. -/
def «85누313-1» : Facts := { property := .realEstate }

/-- 84누510-1 (선고 19850813). 부(소외인)가 공무원 신분 때문에 1978.9.경부터 연립주택 건축허가·보존등기·분양계약 명의만 원고들(아들)에게 신탁한 것이므로 대지 증여가 아님. 1981.12.31 개정 제32조의2는 1982.1.1부터 시행되어 소급적용 불가. 원심 지지, 신의칙 위배 주장도 배척. -/
def «84누510-1» : Facts := { property := .realEstate }

/-- 85누934-1 (선고 19860909). 원고 등 21인이 부일청과시장에 대여, 1982.7.1 원고 명의 가등기 후 1983.5.6 본등기. 피고는 다른 채권자 20인을 실질소유자로 보아 증여의제 과세. 대법원은 채권자들은 담보권을 보유할 뿐 소유권자가 아니므로 증여의제 규정이 적용될 여지가 없다며 원심 지지. registration_date는 본등기일. -/
def «85누934-1» : Facts := { property := .realEstate, date := some 19830506, ownerDiffers := some false }

/-- 85누677-1 (선고 19861125). 원고가 1983.3.24 주택 매수, 5.30 원고 명의 등기, 매수자금 중 2,450만원은 처 소유 가옥 매각대금. 원심은 부부간 자금제공은 증여로 단정할 수 없다며 과세 취소. 대법원은 개정 조문은 단순 명의신탁에도 적용되므로 처의 지분 명의신탁이 인정되면 등기일에 증여의제되어야 하는데 원심이 명의신탁 여부를 심리하지 않았다며 파기환송(증여의제 방향,  -/
def «85누677-1» : Facts := { property := .realEstate, date := some 19830530, ownerDiffers := none }

/-- 86누382-2 (선고 19870210). 법리: 제32조의2 제1항은 합의·의사연락에 의한 등기에만 적용되고 일방적 행위에 의한 경우엔 적용 불가(원심 법리 지지). 그러나 원고들이 전심절차와 소장에서 명의를 빌려주었다고 자인했고 제소전화해조서도 명의신탁을 전제로 하며 농지 등기에 원고들 협력이 필요했을 것이므로, 일방적 등기라는 원심 사실인정은 경험칙 위배라며 파기환송. 등기일은 1983.7.2 -/
def «86누382-2» : Facts := { property := .realEstate }

/-- 84누363-1 (선고 19870224). 원심은 1982.1.8 강명심에서 원고 앞 이전등기가 합의에 의한 명의신탁에 불과해 증여가 아니라며 과세 취소. 대법원은 직권으로 개정 조항이 단순 명의신탁에도 적용된다며 원심이 조항을 간과·오해했다고 파기환송. -/
def «84누363-1» : Facts := { property := .realEstate, date := some 19820108 }

/-- 86누82-1 (선고 19870224). 김형목이 아들들 토지 매각대금으로 대한투자신탁 기명식 수익증권을 매입하여 아들들의 생모인 원고와 상의 없이 원고 이름으로 수익증권원부에 등록. 일방적 행위이므로 증여의제 불적용, 원심 지지. -/
def «86누82-1» : Facts := { property := .otherRegistered, agreement := some false }

/-- 85누1001-1 (선고 19870310). 원고회사가 1982.3.8~1983.2.16 사이 간부사원 3인 명의로 13필지 등기 후 각 2개월 내 회사 명의로 이전. 원심은 입법취지·일시적 수탁·과세원인 해소·자유의사 억압 등을 이유로 적용 배제. 대법원은 합의·의사소통하 등기인 이상 내부관계 불문 증여의제된다며 파기환송. -/
def «85누1001-1» : Facts := { property := .realEstate }

/-- 86누341-1 (선고 19870324). 대법원은 등기 등을 요하는 재산은 부동산·자동차·선박·중기·주권·사채권 등 법률상 효력발생요건 내지 대항요건으로 등기 등이 요구되는 경우만이고, 계약상 장부 기재 약정에 불과한 골프회원권은 포함되지 않는다고 판단. 원심의 강제집행 기준 설시는 부적절하나 결론 정당. -/
def «86누341-1» : Facts := { property := .unregistered }

/-- 85누363-1 (선고 19870428). 원고는 1981.1.29 명성엔지니어링 주식 100주, 1982.2.12 명성식품 주식 15,000주의 주주명부상 소유자로 등재되었으나, 실질소유자 김철호가 사전통지·승낙 없이 임의로 등재한 것(명의 도용). 구법 제32조의2는 단순 명의신탁에 적용되지 않고, 현행법은 합의·승낙하 등기에만 적용되므로 증여의제 불가, 원심 지지. 등재일이 두 개(1981.1 -/
def «85누363-1» : Facts := { agreement := some false }

/-- 86누486-1 (선고 19870428). 한국산업리스가 1983.10.7 골프회원권 취득, 같은 달 8일 부사장인 원고 명의로 회원명부 등재, 1985.5.24 회사 명의 환원. 원심은 부득이한 조치이고 환원으로 과세요건 소멸했다며 과세 취소. 대법원은 승낙하 등재인 이상 내부사정으로 적용 배제 불가, 과세요건은 과세당시 기준이므로 과세 후 환원은 무관하다며 파기환송. 골프회원권의 대상재산 여부는 -/
def «86누486-1» : Facts := { property := .otherRegistered, date := some 19831008 }

/-- 87누193-1 (선고 19870721). 원고가 김옥란 명의로 건축허가 받아 신축 후 1984.10.29 김옥란 명의 보존등기, 11.1 원고 명의 이전등기. 원심은 실질관계 불문 증여의제되고, 제29조의2 제4항은 반환에 대한 재과세 배제 취지일 뿐 당초 증여의제 과세를 면제하는 것이 아니라고 판단, 대법원 지지. 보존등기이므로 registration_kind other. 합의 여부 사실인정은  -/
def «87누193-1» : Facts := { property := .realEstate, date := some 19841029, returnedInTime := true }

/-- 87누118-1 (선고 19871013). 부 허찬이 1983. 원고 명의 청약예금으로 원고 명의 당첨·분양계약(1983.11.25) 후 1984.11.20 자기 명의로 변경, 1985.1.23 자기 명의 이전등기. 원심은 증여의제 과세 일부 인정(과세표준 일부만). 대법원은 분양자명부·분양계약서 명의변경이 법률상 효력발생·대항요건이 아니므로 당첨권은 대상재산이 아니어서 과세처분 전부 위법이라며 원 -/
def «87누118-1» : Facts := { property := .unregistered }

/-- 87누500-1 (선고 19871026). 박해선이 대웅건설(1983.8.29 설립)을 인수하여 원고들과의 합의 아래 주주명부에 원고들을 주주로 등재. 기명주식은 명의개서를 요하는 재산이고 주권 미발행·양도절차 부존재와 무관하게 증여의제된다며 원심 판단 지지. 등재일은 판결문에 없음. -/
def «87누500-1» : Facts := { property := .stock }

/-- 87누512-1 (선고 19871124). 금강개발 주식은 법 개정 전 원고 명의로 등재. 구법상 증여의제는 신탁법상 신탁의 공시 해태에 관한 것이어서 단순 명의신탁에는 적용 불가. 신탁법상 신탁이나 합의를 인정할 증거도 없음. 원심 지지. -/
def «87누512-1» : Facts := { agreement := some false }

/-- 87누512-2 (선고 19871124). 김철호가 원고 승낙 없이 일방적으로 주주명부에 원고 명의로 등재하고 알리지도 않았으며 원고는 주주권 행사 사실 없음. 명의 도용으로 개정법 제32조의2 적용 불가, 원심 지지. -/
def «87누512-2» : Facts := { agreement := some false }

/-- 87누512-3 (선고 19871124). 원고가 대금을 납입하여 적법하게 취득한 실질주주이므로 증여세 부과 여지가 없다는 원심 판단 지지. -/
def «87누512-3» : Facts := { ownerDiffers := some false }

/-- 87누1052-1 (선고 19880425). 원심은 원고 명의 등기가 실질소유자 권태균에 의해 일방적으로 경료되었다는 원고 주장을 증거 없다고 배척하고 증여의제 인정. 대법원은 일방적 경료 사실은 주장자에게 입증책임이 있다며 지지. 합의 자체가 적극 인정된 것은 아니어서 trust_agreement는 null(입증 실패). -/
def «87누1052-1» : Facts := { property := .realEstate }

/-- 87누1052-2 (선고 19880425). 원심은 원고 명의 등기 없이 권태균이 원고 명의를 빌려 매수 후 전매한 일부 토지까지 증여의제 대상으로 봄. 대법원은 명의자 앞으로 이전등기를 하지 않은 이상 증여의제 규정 적용 여지가 없다며 원고 패소부분 파기환송(등기 요건 불충족). -/
def «87누1052-2» : Facts := { property := .realEstate, registered := some false }

/-- 88누2755-1 (선고 19880614). 분양자명부·분양계약서상 명의변경은 권리변동이나 대항요건 등 법적 효력이 없으므로 아파트당첨권은 대상재산이 아님. 원고가 부 허찬으로부터 계약금 등을 증여받지 않았다는 원심 확정 사실도 지지, 제34조 제1항 적용 여지도 없음. -/
def «88누2755-1» : Facts := { property := .unregistered }

/-- 88누1033-1 (선고 19880906). 김기영 1983.12.24 사망, 처 정씨와 원고 공동상속. 상속등기 없이 정씨가 상속분 2분의 1 지분을 원고에게 명의신탁하기로 하여 1983.12.31 또는 1984.1.16 매매 형식으로 원고 단독명의 이전등기. 합의·의사소통하 등기면 실질 증여 여부 불문 증여의제, 원심 지지. 등기일이 두 개라 registration_date null. -/
def «88누1033-1» : Facts := { property := .realEstate }

/-- 88누27-1 (선고 19881011). 원고 명의 토지 등기가 실질소유자 조정환에 의해 일방적으로 이루어졌다는 원고 주장은 증거 없어 배척, 증여의제 인정한 원심 지지. 일방적 경료는 주장자가 입증. 과세처분 후 신탁해제 원인 이전등기를 해도 과세원인은 소멸하지 않고, 이런 해석이 헌법 제22조에 배치되지 않음. -/
def «88누27-1» : Facts := { property := .realEstate }

/-- 88누10060-1 (선고 19881227). 평창기업이 1986.5.27~6.28 4차례 증자, 원고들이 혼합관리된 금융자산에서 자금이동으로 주식 인수. 기명식예금은 실질 지배자를 예금주로 보므로 예금명의자를 곧 실질 예금주로 볼 수 없고, 인출액과 인수대금 불일치는 관리 결과일 뿐 상호 증여나 타인 명의 취득으로 볼 수 없으며 명의신탁 합의도 단정 불가. 원심(과세 위법) 지지. -/
def «88누10060-1» : Facts := { ownerDiffers := some false, agreement := some false }

/-- 88누2632-2 (선고 19890314). 대명종합건설 대표이사 백제곤이 원고와 의사연락 없이 임의로 원고 이름으로 증자 주식을 인수·주주명부 등재했다는 원고 주장을 증거 없다며 배척한 원심 지지(과세 유지). 합의가 적극 인정된 것은 아니어서 trust_agreement null. -/
def «88누2632-2» : Facts := { property := .stock }

/-- 88누3925-1 (선고 19890523). 파주운동용구협동소조합이 원고 명의 건축허가로 1985.12.18경 신축, 조합 명의 허가변경 불가로 원고와 합의하에 1985.12.21 원고 명의 보존등기 후 즉일 연번으로 조합 명의 이전등기. 대법원은 입법취지(가장행위에 의한 조세회피 방지, 명의자의 법률상 지위에 대한 담세)에 비추어 적용 배제한 원심 지지. -/
def «88누3925-1» : Facts := { property := .realEstate, date := some 19851221, avoidance := some false }

/-- 88누5464-1 (선고 19891222). 서울석유가 LPG충전소 부지로 매수했으나 매도인이 법인 명의 이전을 거절하여 대표이사인 원고에게 명의신탁 등기 후 회사 앞 이전. 원심은 내부관계 불문 증여의제라며 청구기각. 대법원은 조세회피목적 없이 다른 사정으로 명의를 달리한 것이 명백하면 과세 위법이라며 파기환송. -/
def «88누5464-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 88누1028-1 (선고 19900227). 환송 후 상고심(환송판결 85누633). 원고가 교회 창시자 소외 1의 지시로 부지를 매수, 원고 승낙 아래 1982.5.20 원고 명의 이전등기, 신탁증서 교부, 1985.4.29 신탁해지 이전등기. 매도인이 실질소유자 앞 이전을 하지 않아 이루어진 등기는 조세회피목적이 없어 토지·입목 모두 증여의제 불가, 원심 지지. 입목의 대상재산 여부·가액 쟁점은  -/
def «88누1028-1» : Facts := { property := .realEstate, date := some 19820520, avoidance := some false }

/-- 89누3465-1 (선고 19900227). 피고는 원고 명의 아파트의 실질소유자를 원고의 형 소외 1로 보아 증여의제 과세. 실질소유자와 명의자가 다르다는 입증책임은 과세관청에 있고 원심이 입증책임을 뒤바꾼 흠은 있으나 피고 반대증거로 적극 인정(분양대금 84%가 형 가족 통장에서 출금)했으므로 결과 정당, 과세 유지. 합의·조세회피목적은 개별 판단 없음. -/
def «89누3465-1» : Facts := { property := .realEstate }

/-- 89누4857-1 (선고 19900313). 원심은 명의신탁 약정에 터잡은 등기라는 사실만으로 증여의제를 인정하여 청구기각. 대법원은 명의신탁 사실인정은 지지하되, 조세회피목적 없는 경우 적용되지 않으므로 그 유무를 석명·심리했어야 한다며 파기환송. 조세회피목적 유무 자체는 미확정이어서 tax_avoidance_purpose null; holding은 법리 방향(목적 없으면 불성립)으로 표기. -/
def «89누4857-1» : Facts := { property := .realEstate }

/-- 90누424-1 (선고 19900313). 한호항공 주식에 관하여 실질소유자 소외 1 및 망 소외 2로부터 원고 앞으로 양도를 원인으로 명의개서. 원심은 조세회피목적 없는 진정한 명의신탁으로 원고는 명의만 보유할 뿐이므로 증여의제 불적용이라 판단, 대법원 지지. 명의개서일은 판결문에 없음. -/
def «90누424-1» : Facts := { avoidance := some false }

/-- 88누4997-1 (선고 19900327). 원심은 실질소유자((주)우성건설)와 명의자(원고)가 다르다는 이유만으로 증여의제를 인정했다. 대법원은 실정법상 제약이나 제3자의 협력거부 등 부득이한 사정으로 조세회피목적이 없었음이 증명되면 증여의제가 적용되지 않는다며, 목적 유무를 심리하지 않은 원심을 파기환송했다. 불성립이 확정된 것은 아니고 심리미진 파기환송임. -/
def «88누4997-1» : Facts := { property := .realEstate }

/-- 89누7832-1 (선고 19900424). 원고가 소외 1의 돈으로 경락받은 부동산을 임의로 자기 명의로 등기했다가 소외 1의 시정요구로 다시 이전해 주었다. 원심은 실질소유자와 명의자가 다르다는 사정만으로 과세 적법이라 했으나, 대법원은 합의·의사소통 없는 일방적 등기에는 제32조의2가 적용되지 않는다며 파기환송했다. -/
def «89누7832-1» : Facts := { property := .realEstate, agreement := some false }

/-- 89누7443-1 (선고 19900427). 원심은 조세회피목적이 없었으므로 증여의제할 수 없다고 판단했고, 대법원은 이를 정당하다며 피고 상고를 기각했다. -/
def «89누7443-1» : Facts := { property := .realEstate, date := some 19840716, avoidance := some false }

/-- 90누2062-1 (선고 19900626). 원고는 명의자일 뿐 실질소유자는 소외인이라는 원심 판단을 지지했다. 조세회피목적 부존재의 입증책임은 명의자에게 있는데 그 증거가 없다며 원고 주장을 배척한 원심을 수긍했다. -/
def «90누2062-1» : Facts := { property := .realEstate, avoidance := some true }

/-- 90누3461-1 (선고 19900713). 원심은 실정법상 제약으로 일시 명의신탁된 것일 뿐 조세회피목적이 없음이 명백하다며 증여의제를 부정했다. 대법원은 원심의 사실인정과 판단을 수긍하고 피고 상고를 기각했다. -/
def «90누3461-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 89누8224-1 (선고 19900724). 원인무효 등기에는 원칙적으로 제32조의2가 적용되지 않지만, 원고가 소외 1과 의논해 자경의사를 가장하여 등기를 마치고 이제 증여세를 면하려 등기무효를 주장하는 것은 신의칙·금반언에 반한다는 원심을 지지했다. 등기일은 판결이 1987.5.20.로 바로잡음(원심은 1987.5.19.로 오기). -/
def «89누8224-1» : Facts := { property := .realEstate, date := some 19870520 }

/-- 89누8224-2 (선고 19900724). 조세회피목적이 없었다는 입증책임은 명의자에게 있는데 그 증거가 없다는 원심 판단을 옳다고 보아 원고 상고를 기각했다. -/
def «89누8224-2» : Facts := { property := .realEstate, date := some 19870520, avoidance := some true }

/-- 90누3430-1 (선고 19900828). 원고 명의 등기가 원고와의 합의·의사소통 없이 남편에 의해 일방적으로 이루어졌다고 인정할 수 없다는 원심의 사실인정을 수긍했다. 예외사정(조세회피목적 없음)이 입증되지 않았으므로 증여의제가 성립한다며 원고 상고를 기각했다. -/
def «90누3430-1» : Facts := { property := .realEstate, avoidance := some true }

/-- 90누530-1 (선고 19900925). 원심은 원고 명의 지분이전등기(1986.9.1. 가등기, 1987.1.27. 본등기)가 공사대금채권 31,000,000원의 담보목적이므로 제32조의2가 적용되지 않는다고 했다. 대법원은 본등기 전날 대금 수령 영수증, 원고가 소외 1의 운전수로 시공능력이 없는 점, 등기 후에도 소외 1이 토지를 처분한 점 등에 비추어 담보목적 인정이 어렵다며 심리미진·채증 -/
def «90누530-1» : Facts := { property := .realEstate, date := some 19870127 }

/-- 90누4143-1 (선고 19901010). 환송 후 원심은 소외 서울석유주식회사의 명의신탁이 증여를 은폐하여 증여세를 회피할 목적이 아니었다며 증여의제를 부정했다. 대법원은 원심의 사실인정과 판단을 정당하다고 보아 피고 상고를 기각했다. -/
def «90누4143-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누5023-1 (선고 19901010). 원심은 소외인이 원고와 의사소통 없이 일방적으로 등기했다는 증거를 믿지 않고 원고 주장을 배척했다. 대법원은 일방적 등기라는 입증책임은 명의자에게 있다며 원심을 지지하고 원고 상고를 기각했다. trust_agreement=true는 합의 부재가 입증되지 않았다는 의미. -/
def «90누5023-1» : Facts := { property := .realEstate }

/-- 90누1403-1 (선고 19901016). 원심은 원고 승낙 없이 일방적으로 등기되었다며(합의 부재) 과세를 위법으로 보았으나, 대법원은 그 사실인정이 채증법칙 위반이라고 배척했다. 다만 부외자금 때문에 금고 명의로 등기할 수 없어 명의신탁한 것이므로 조세회피목적이 없음이 명백하다며 결론은 정당하다고 상고를 기각했다. trust_agreement=true는 승낙 없는 등기라는 원심 인정이 배척되었다 -/
def «90누1403-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누2291-1 (선고 19901023). 원심은 매도인들의 법인 명의 등기 거절로 대표이사인 원고에게 명의신탁했고 곧 법인 명의로 환원되었다고 인정했다. 대법원은 조세회피목적 없이 이루어진 명의신탁임이 명백하다며 피고 상고를 기각했고, 제3자의 다른 세금 회피가능성 주장은 배척했다. -/
def «90누2291-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누5320-2 (선고 19901109). 원심은 원고 2, 3이 1983.3.7. 원고 1에게 대지의 소유명의를 신탁하여 등기했다고 인정하고, 담보목적이라 조세회피목적이 없다는 주장의 증거를 배척했다. 대법원은 부득이한 사정에 관한 주장·입증책임이 명의자에게 있다며 원심의 증거 취사를 수긍하고 원고들 상고를 기각했다. -/
def «90누5320-2» : Facts := { property := .realEstate, date := some 19830307, avoidance := some true }

/-- 90누1489-1 (선고 19901113). 원심은 소외 서울석유주식회사가 1982.2.9.경 매입한 토지를 원고 등 공동명의로 등기한 것에 조세회피목적이 없다는 증거가 없다며 과세를 유지했다. 대법원은 증거상 증여를 은폐하여 증여세를 회피할 목적이라 할 수 없다며 심리미진·채증법칙 위반으로 파기환송했다. 등기일은 '그시경'으로만 적혀 있어 null. -/
def «90누1489-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누240-1 (선고 19901113). 원심은 실질매수인들이 농지매매증명을 얻기 힘들어 중개인인 원고 명의로 일단 명의신탁했다고 인정했다. 대법원은 실정법적 제약 때문에 증여세 회피 목적 없이 이루어진 명의신탁임이 명백하다며 피고 상고를 기각했다. -/
def «90누240-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누5450-1 (선고 19901113). 원심은 서울칸트리 구락부가 골프장 확장용으로 매수한 농지를 실정법상 제약 때문에 자회사 직원인 원고들 명의로 등기한 것으로 증여세 회피목적이 없다고 판단했다. 대법원은 이를 정당하다며 피고 상고를 기각했다. -/
def «90누5450-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누1441-1 (선고 19901123). 원심은 원고 명의로 된 소외 1, 2 지분에 대해 조세회피목적이 없다고 할 수 없다며 증여의제 과세를 정당하다고 했다. 대법원은 건축허가 명의 때문에 단독 보존등기를 하고 곧 제3자에게 이전한 것이므로 조세회피목적이 있었다고 단정할 수 없다며 법리오해로 파기환송했다. registration_kind 'other'는 소유권보존등기. -/
def «90누1441-1» : Facts := { property := .realEstate, date := some 19850604, avoidance := some false }

/-- 90누2321-1 (선고 19901123). 원심은 소외 제일특수화물합자회사가 주차장용 농지를 매수했으나 위 사정으로 무한책임사원인 원고에게 명의신탁했다고 인정했다. 대법원은 조세회피목적 없는 명의신탁이라며 피고 상고(입증책임 전도 주장 등)를 기각했다. -/
def «90누2321-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 90누3942-1 (선고 19901207). 원고가 1987.6월경부터 1988.2월경까지 토지 50필지를 매수해 소외인들과 명의신탁 합의 후 그들 명의로 등기한 사안. 원심은 회피대상 조세가 모든 세목이라는 전제에서 조세회피목적 부존재 입증이 없다며 과세를 유지했다. 대법원은 증여세 회피목적 없이 다른 사정으로 명의를 달리한 경우 과세가 위법하다며 원심이 제32조의2 해석을 그르쳤다고 증여의제 부분 -/
def «90누3942-1» : Facts := { property := .realEstate }

/-- 90누8329-1 (선고 19910327). 원심은 한호항공 주식의 원고 앞 명의개서가 계열사 처분압력 모면 목적의 증여세 회피목적 없는 진정한 명의신탁이라 증여의제할 수 없다고 판단했다. 대법원은 이를 정당하다며 피고 상고를 기각했다. -/
def «90누8329-1» : Facts := { avoidance := some false }

/-- 90누9322-1 (선고 19910327). 원심은 주식회사 화신전선이 매수한 대지·건물을 매도인의 거절로 경리직원인 원고 명의로 등기한 것은 증여세 회피목적이 아니라며 과세를 취소했다. 대법원은 이를 옳다고 보아 피고 상고를 기각했다. -/
def «90누9322-1» : Facts := { property := .realEstate, avoidance := some false }

/-- 91누1868-1 (선고 19910528). 원심은 소외 1이 1981.7.31. 매수해 교회 명의로 등기한 부동산을 은행융자를 위해 1984.8.16. 며느리인 원고 명의로 이전한 것에 증여세 회피목적이 없다며 과세를 취소했다. 대법원은 그 인정이 경험법칙에 어긋난 채증법칙 위반이라며 파기환송했다. 성립이 확정된 것은 아니고 조세회피목적 부존재 입증이 없다는 방향. -/
def «91누1868-1» : Facts := { property := .realEstate, date := some 19840816, avoidance := some true }

/-- 91누1943-1 (선고 19910528). 원심은 소외인 소유 부동산의 원고 명의 등기가 원고의 의사와 관계없이 원고가 모르는 사이에 된 것이라 인정하고 제32조의2 적용을 부정했다. 대법원은 이를 정당하다며 피고 상고를 기각했다. -/
def «91누1943-1» : Facts := { property := .realEstate, agreement := some false }

/-- 91누6429-1 (선고 19911008). 피고는 1985.2.16. 딸로부터 원고(아버지) 앞 매매 등기를 직계존비속 간 양도(제34조 제1항)로 보아 과세했다. 원심은 증여 시인 확인서의 증명력을 배척하고, 일시 명의신탁이므로 제34조도 적용되지 않으며 재산보전 목적이라 조세회피목적이 없어 제32조의2 증여의제도 할 수 없다고 판단했고, 대법원은 이를 옳다고 보아 피고 상고를 기각했다. -/
def «91누6429-1» : Facts := { property := .realEstate, date := some 19850216, avoidance := some false }

/-- 94누11729-1 (선고 19951114). 원심은 실질소유자 소외 1, 2가 원고 명의를 빌려 토지를 등기한 데 조세회피목적이 없었음을 인정할 증거가 없다며 개정 제32조의2로 증여의제했다. 대법원은 부동산등기특별조치법 제7조 제2항에 의하지 않은 명의신탁도 조세회피목적이 없으면 제외되나 입증책임은 명의자에게 있고, 단서의 조세는 증여세에 한정되지 않는다며 원심을 지지했다. real_name_act -/
def «94누11729-1» : Facts := { property := .realEstate, avoidance := some true }

/-- 95누13531-1 (선고 19960531). 원심은 주식회사 한영건축 공동대표이사인 소외인이 원고들(운전기사, 현장관리자, 자재부장)의 동의·승낙 없이 주주명부에 원고들 명의로 등재했으므로 증여의제 규정을 적용할 수 없다고 판단했다. 대법원은 이를 옳다고 보고 원심의 가정적 판단에 대한 상고이유는 결과에 영향이 없다며 피고들 상고를 기각했다. 명의개서 경위(양도/신주)는 판결에 기재 없음. -/
def «95누13531-1» : Facts := { agreement := some false }

theorem «78누396-1_fail» : calibrated «78누396-1» ≠ notDeemed := by decide
theorem «85누313-1_fail» : calibrated «85누313-1» ≠ notDeemed := by decide
theorem «84누510-1_fail» : calibrated «84누510-1» ≠ notDeemed := by decide
theorem «85누934-1_ok» : calibrated «85누934-1» = notDeemed := by decide
theorem «85누677-1_ok» : calibrated «85누677-1» = undetermined := by decide
theorem «86누382-2_fail» : calibrated «86누382-2» ≠ deemed := by decide
theorem «84누363-1_fail» : calibrated «84누363-1» ≠ deemed := by decide
theorem «86누82-1_ok» : calibrated «86누82-1» = notDeemed := by decide
theorem «85누1001-1_fail» : calibrated «85누1001-1» ≠ deemed := by decide
theorem «86누341-1_ok» : calibrated «86누341-1» = notDeemed := by decide
theorem «85누363-1_ok» : calibrated «85누363-1» = notDeemed := by decide
theorem «86누486-1_ok» : calibrated «86누486-1» = deemed := by decide
theorem «87누193-1_fail» : calibrated «87누193-1» ≠ deemed := by decide
theorem «87누118-1_ok» : calibrated «87누118-1» = notDeemed := by decide
theorem «87누500-1_ok» : calibrated «87누500-1» = deemed := by decide
theorem «87누512-1_ok» : calibrated «87누512-1» = notDeemed := by decide
theorem «87누512-2_ok» : calibrated «87누512-2» = notDeemed := by decide
theorem «87누512-3_ok» : calibrated «87누512-3» = notDeemed := by decide
theorem «87누1052-1_fail» : calibrated «87누1052-1» ≠ deemed := by decide
theorem «87누1052-2_ok» : calibrated «87누1052-2» = notDeemed := by decide
theorem «88누2755-1_ok» : calibrated «88누2755-1» = notDeemed := by decide
theorem «88누1033-1_fail» : calibrated «88누1033-1» ≠ deemed := by decide
theorem «88누27-1_fail» : calibrated «88누27-1» ≠ deemed := by decide
theorem «88누10060-1_ok» : calibrated «88누10060-1» = notDeemed := by decide
theorem «88누2632-2_ok» : calibrated «88누2632-2» = deemed := by decide
theorem «88누3925-1_ok» : calibrated «88누3925-1» = notDeemed := by decide
theorem «88누5464-1_ok» : calibrated «88누5464-1» = notDeemed := by decide
theorem «88누1028-1_ok» : calibrated «88누1028-1» = notDeemed := by decide
theorem «89누3465-1_fail» : calibrated «89누3465-1» ≠ deemed := by decide
theorem «89누4857-1_ok» : calibrated «89누4857-1» = undetermined := by decide
theorem «90누424-1_ok» : calibrated «90누424-1» = notDeemed := by decide
theorem «88누4997-1_ok» : calibrated «88누4997-1» = undetermined := by decide
theorem «89누7832-1_ok» : calibrated «89누7832-1» = notDeemed := by decide
theorem «89누7443-1_ok» : calibrated «89누7443-1» = notDeemed := by decide
theorem «90누2062-1_fail» : calibrated «90누2062-1» ≠ deemed := by decide
theorem «90누3461-1_ok» : calibrated «90누3461-1» = notDeemed := by decide
theorem «89누8224-1_fail» : calibrated «89누8224-1» ≠ deemed := by decide
theorem «89누8224-2_fail» : calibrated «89누8224-2» ≠ deemed := by decide
theorem «90누3430-1_fail» : calibrated «90누3430-1» ≠ deemed := by decide
theorem «90누530-1_fail» : calibrated «90누530-1» ≠ deemed := by decide
theorem «90누4143-1_ok» : calibrated «90누4143-1» = notDeemed := by decide
theorem «90누5023-1_fail» : calibrated «90누5023-1» ≠ deemed := by decide
theorem «90누1403-1_ok» : calibrated «90누1403-1» = notDeemed := by decide
theorem «90누2291-1_ok» : calibrated «90누2291-1» = notDeemed := by decide
theorem «90누5320-2_fail» : calibrated «90누5320-2» ≠ deemed := by decide
theorem «90누1489-1_ok» : calibrated «90누1489-1» = notDeemed := by decide
theorem «90누240-1_ok» : calibrated «90누240-1» = notDeemed := by decide
theorem «90누5450-1_ok» : calibrated «90누5450-1» = notDeemed := by decide
theorem «90누1441-1_ok» : calibrated «90누1441-1» = notDeemed := by decide
theorem «90누2321-1_ok» : calibrated «90누2321-1» = notDeemed := by decide
theorem «90누3942-1_ok» : calibrated «90누3942-1» = undetermined := by decide
theorem «90누8329-1_ok» : calibrated «90누8329-1» = notDeemed := by decide
theorem «90누9322-1_ok» : calibrated «90누9322-1» = notDeemed := by decide
theorem «91누1868-1_fail» : calibrated «91누1868-1» ≠ deemed := by decide
theorem «91누1943-1_ok» : calibrated «91누1943-1» = notDeemed := by decide
theorem «91누6429-1_ok» : calibrated «91누6429-1» = notDeemed := by decide
theorem «94누11729-1_fail» : calibrated «94누11729-1» ≠ deemed := by decide
theorem «95누13531-1_ok» : calibrated «95누13531-1» = notDeemed := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누396-1_literal_fails» : literal «78누396-1» ≠ notDeemed := by decide
theorem «85누313-1_literal_fails» : literal «85누313-1» ≠ notDeemed := by decide
theorem «84누510-1_literal_fails» : literal «84누510-1» ≠ notDeemed := by decide
theorem «85누934-1_literal» : literal «85누934-1» = notDeemed := by decide
theorem «85누677-1_literal» : literal «85누677-1» = undetermined := by decide
theorem «86누382-2_literal_fails» : literal «86누382-2» ≠ deemed := by decide
theorem «84누363-1_literal_fails» : literal «84누363-1» ≠ deemed := by decide
theorem «86누82-1_literal» : literal «86누82-1» = notDeemed := by decide
theorem «85누1001-1_literal_fails» : literal «85누1001-1» ≠ deemed := by decide
theorem «86누341-1_literal» : literal «86누341-1» = notDeemed := by decide
theorem «85누363-1_literal» : literal «85누363-1» = notDeemed := by decide
theorem «86누486-1_literal» : literal «86누486-1» = deemed := by decide
theorem «87누193-1_literal_fails» : literal «87누193-1» ≠ deemed := by decide
theorem «87누118-1_literal» : literal «87누118-1» = notDeemed := by decide
theorem «87누500-1_literal» : literal «87누500-1» = deemed := by decide
theorem «87누512-1_literal» : literal «87누512-1» = notDeemed := by decide
theorem «87누512-2_literal» : literal «87누512-2» = notDeemed := by decide
theorem «87누512-3_literal» : literal «87누512-3» = notDeemed := by decide
theorem «87누1052-1_literal_fails» : literal «87누1052-1» ≠ deemed := by decide
theorem «87누1052-2_literal» : literal «87누1052-2» = notDeemed := by decide
theorem «88누2755-1_literal» : literal «88누2755-1» = notDeemed := by decide
theorem «88누1033-1_literal_fails» : literal «88누1033-1» ≠ deemed := by decide
theorem «88누27-1_literal_fails» : literal «88누27-1» ≠ deemed := by decide
theorem «88누10060-1_literal» : literal «88누10060-1» = notDeemed := by decide
theorem «88누2632-2_literal» : literal «88누2632-2» = deemed := by decide
theorem «88누3925-1_literal» : literal «88누3925-1» = notDeemed := by decide
theorem «88누5464-1_literal» : literal «88누5464-1» = notDeemed := by decide
theorem «88누1028-1_literal» : literal «88누1028-1» = notDeemed := by decide
theorem «89누3465-1_literal_fails» : literal «89누3465-1» ≠ deemed := by decide
theorem «89누4857-1_literal» : literal «89누4857-1» = undetermined := by decide
theorem «90누424-1_literal» : literal «90누424-1» = notDeemed := by decide
theorem «88누4997-1_literal» : literal «88누4997-1» = undetermined := by decide
theorem «89누7832-1_literal» : literal «89누7832-1» = notDeemed := by decide
theorem «89누7443-1_literal» : literal «89누7443-1» = notDeemed := by decide
theorem «90누2062-1_literal_fails» : literal «90누2062-1» ≠ deemed := by decide
theorem «90누3461-1_literal» : literal «90누3461-1» = notDeemed := by decide
theorem «89누8224-1_literal_fails» : literal «89누8224-1» ≠ deemed := by decide
theorem «89누8224-2_literal_fails» : literal «89누8224-2» ≠ deemed := by decide
theorem «90누3430-1_literal_fails» : literal «90누3430-1» ≠ deemed := by decide
theorem «90누530-1_literal_fails» : literal «90누530-1» ≠ deemed := by decide
theorem «90누4143-1_literal» : literal «90누4143-1» = notDeemed := by decide
theorem «90누5023-1_literal_fails» : literal «90누5023-1» ≠ deemed := by decide
theorem «90누1403-1_literal» : literal «90누1403-1» = notDeemed := by decide
theorem «90누2291-1_literal» : literal «90누2291-1» = notDeemed := by decide
theorem «90누5320-2_literal_fails» : literal «90누5320-2» ≠ deemed := by decide
theorem «90누1489-1_literal» : literal «90누1489-1» = notDeemed := by decide
theorem «90누240-1_literal» : literal «90누240-1» = notDeemed := by decide
theorem «90누5450-1_literal» : literal «90누5450-1» = notDeemed := by decide
theorem «90누1441-1_literal» : literal «90누1441-1» = notDeemed := by decide
theorem «90누2321-1_literal» : literal «90누2321-1» = notDeemed := by decide
theorem «90누3942-1_literal» : literal «90누3942-1» = undetermined := by decide
theorem «90누8329-1_literal» : literal «90누8329-1» = notDeemed := by decide
theorem «90누9322-1_literal» : literal «90누9322-1» = notDeemed := by decide
theorem «91누1868-1_literal_fails» : literal «91누1868-1» ≠ deemed := by decide
theorem «91누1943-1_literal» : literal «91누1943-1» = notDeemed := by decide
theorem «91누6429-1_literal» : literal «91누6429-1» = notDeemed := by decide
theorem «94누11729-1_literal_fails» : literal «94누11729-1» ≠ deemed := by decide
theorem «95누13531-1_literal» : literal «95누13531-1» = notDeemed := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누396-1", «78누396-1», notDeemed),
  ("85누313-1", «85누313-1», notDeemed),
  ("84누510-1", «84누510-1», notDeemed),
  ("85누934-1", «85누934-1», notDeemed),
  ("85누677-1", «85누677-1», undetermined),
  ("86누382-2", «86누382-2», deemed),
  ("84누363-1", «84누363-1», deemed),
  ("86누82-1", «86누82-1», notDeemed),
  ("85누1001-1", «85누1001-1», deemed),
  ("86누341-1", «86누341-1», notDeemed),
  ("85누363-1", «85누363-1», notDeemed),
  ("86누486-1", «86누486-1», deemed),
  ("87누193-1", «87누193-1», deemed),
  ("87누118-1", «87누118-1», notDeemed),
  ("87누500-1", «87누500-1», deemed),
  ("87누512-1", «87누512-1», notDeemed),
  ("87누512-2", «87누512-2», notDeemed),
  ("87누512-3", «87누512-3», notDeemed),
  ("87누1052-1", «87누1052-1», deemed),
  ("87누1052-2", «87누1052-2», notDeemed),
  ("88누2755-1", «88누2755-1», notDeemed),
  ("88누1033-1", «88누1033-1», deemed),
  ("88누27-1", «88누27-1», deemed),
  ("88누10060-1", «88누10060-1», notDeemed),
  ("88누2632-2", «88누2632-2», deemed),
  ("88누3925-1", «88누3925-1», notDeemed),
  ("88누5464-1", «88누5464-1», notDeemed),
  ("88누1028-1", «88누1028-1», notDeemed),
  ("89누3465-1", «89누3465-1», deemed),
  ("89누4857-1", «89누4857-1», undetermined),
  ("90누424-1", «90누424-1», notDeemed),
  ("88누4997-1", «88누4997-1», undetermined),
  ("89누7832-1", «89누7832-1», notDeemed),
  ("89누7443-1", «89누7443-1», notDeemed),
  ("90누2062-1", «90누2062-1», deemed),
  ("90누3461-1", «90누3461-1», notDeemed),
  ("89누8224-1", «89누8224-1», deemed),
  ("89누8224-2", «89누8224-2», deemed),
  ("90누3430-1", «90누3430-1», deemed),
  ("90누530-1", «90누530-1», deemed),
  ("90누4143-1", «90누4143-1», notDeemed),
  ("90누5023-1", «90누5023-1», deemed),
  ("90누1403-1", «90누1403-1», notDeemed),
  ("90누2291-1", «90누2291-1», notDeemed),
  ("90누5320-2", «90누5320-2», deemed),
  ("90누1489-1", «90누1489-1», notDeemed),
  ("90누240-1", «90누240-1», notDeemed),
  ("90누5450-1", «90누5450-1», notDeemed),
  ("90누1441-1", «90누1441-1», notDeemed),
  ("90누2321-1", «90누2321-1», notDeemed),
  ("90누3942-1", «90누3942-1», undetermined),
  ("90누8329-1", «90누8329-1», notDeemed),
  ("90누9322-1", «90누9322-1», notDeemed),
  ("91누1868-1", «91누1868-1», deemed),
  ("91누1943-1", «91누1943-1», notDeemed),
  ("91누6429-1", «91누6429-1», notDeemed),
  ("94누11729-1", «94누11729-1», deemed),
  ("95누13531-1", «95누13531-1», notDeemed)
]

end VJK.Gift.NomineeTrust.Holdout
