import VerifiedJudgeKr.NTS.SecondaryLiability

/-!
# 제2차 납세의무 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts39/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.SecondaryLiability.Holdout

open Verdict

/-- 78누107-1 (선고 19781128). 원심은 세금 논의·채무 인수·고용 승계 약정이 없고 개별 매수에 불과하다며 사업양수인이 아니라고 보아 지정처분을 취소했다. 대법원은 양도계약이 대상별로 따로 이루어졌어도 한 사업장의 사업 전부에 관하여 행하여졌다면 포괄적 승계에 해당하고, 세금 논의·채무 인수·고용 승계 부재는 장애사유가 아니라며 원심을 파기환송했다(원심의 일부 청구 판단누락도 지적). -/
def «78누107-1» : Facts := { date := 19781128, kind := .transferee, transferOk := some true }

/-- 79누81-1 (선고 19790612). 법인세 납세의무 성립일은 사업연도 종료일인 1975.12.31이고 그 현재 원고들 소유 주식금액 합계는 발행주식 총액의 약 38.2%에 불과하여 과점주주가 아니다. 납세의무 성립일을 결정고지일(1976.9.17)로 보아야 한다는 피고 주장(제21조 제2항 제4호)은 수시부과 법인세에 관한 규정이라 배척한 원심을 지지했다. -/
def «79누81-1» : Facts := { date := 19751231, kind := .shareholder, groupRatio := some 3820, shareholderAtDate := some true }

/-- 79누181-1 (선고 19800212). 원심은 소외 회사 폐업일이 1976.12.31 이후이고 주식양도가 국세의 납세의무종료일 및 납부기간종료일 이전인 1976.12.30에 이루어졌다고 인정하여 원고들이 제39조·제40조의 제2차 납세의무자가 아니라고 판단했고, 대법원은 이를 정당하다고 했다. 판결문상 기준일 표현이 불명확하다. -/
def «79누181-1» : Facts := { date := 19800212, kind := .shareholder, shareholderAtDate := some false }

/-- 79누181-3 (선고 19800212). 원심은 외상대금 변제를 위한 개별 자산양도일 뿐 포괄 승계가 없다고 보았다. 대법원은 영업상 필요한 자산까지 포함되고 평가액이 자본총액을 넘어 남은 자산이 없는 점, 원고들이 기업결합관계로 하나의 경제단위인 점, 독점판매권이 되돌아가고 소외 회사가 폐업한 점에 비추어 사업이 원고들 또는 적어도 국도화학에 양도되었다고 보아, 양수 사업의 종류·범위와 부담 세 -/
def «79누181-3» : Facts := { date := 19800212, kind := .transferee, transferOk := some true }

/-- 80누150-1 (선고 19800909). 원고가 영업설비 일체와 영업 부채 대부분을 인수하고 그 장소로 본점을 옮겨 소외 회사 영업(봉재업)을 추가한 점에 비추어 사업의 포괄적 승계로 본 원심 판단을 정당하다고 하여 원고 상고를 기각했다. -/
def «80누150-1» : Facts := { date := 19800909, kind := .transferee, transferOk := some true }

/-- 80누150-3 (선고 19800909). 사업양도에 따른 자산양도에 대한 법인세·방위세는 양도 당시 양도인에게 부과된 것도 아니고 양도인의 사업에 관한 것도 아니어서 제2차 납세의무 대상이 아니라는 원심 판단을 지지하고 피고 상고를 기각했다. -/
def «80누150-3» : Facts := { date := 19800909, kind := .transferee, transferOk := some true }

/-- 79누447-1 (선고 19801014). 원심은 기준 주주만 과점주주이고 원고는 조성필(4촌)과만 특수관계여서 합계 51% 미달이라 보았다. 대법원은 특정 주주와 특수관계에 있는 모든 주주의 주식을 합하여 51% 이상이면 그들 사이에 특수관계가 없어도 전원이 과점주주라 하여 원심을 파기환송했다. 원고 지분 10%는 20,000주 중 2,000주에서 산출한 값이다. -/
def «79누447-1» : Facts := { date := 19751231, kind := .shareholder, groupRatio := some 7200, ownRatio := some 1000, related := some true, shareholderAtDate := some true }

/-- 80누403-1 (선고 19810113). 원고는 대표이사 명의를 빌려주었을 뿐 업무수행·경영참여·주식소유·배당수령이 전혀 없었다. 장모와 특수관계는 인정되나 법인 운영을 실질적으로 지배할 위치에 있어야 과점주주이므로 형식상 등재만으로는 과점주주가 아니라는 원심을 지지했다. -/
def «80누403-1» : Facts := { date := 19810113, kind := .shareholder, groupRatio := some 6000, ownRatio := some 5000, nominalOnly := some true, actualControl := some false, related := some true }

/-- 80누500-1 (선고 19810324). 주식 전부 매수와 주정량 배정 승계만으로는 구 국세징수법 제16조 및 국세기본법 제41조·시행령 제22조의 사업양수인으로 볼 수 없다는 원심 판단을 정당하다고 했다. -/
def «80누500-1» : Facts := { date := 19810324, kind := .transferee, transferOk := some false }

/-- 80누223-2 (선고 19820511). 인정상여는 소득금액변동통지를 받은 날(1977.9.) 지급된 것으로 보아 그때 원천징수의무와 불이행 가산세 납세의무가 성립하는데, 1977.3.21 처제(소외 2)가 3,500주를 양도하여 그 시점에 원고(30,000주 중 10,000주)와 처(4,000주)는 과점주주가 아니었다. 지정처분 취소를 명한 원심을 지지했고, 주식양도 사실 인정도 정당하다고 했다 -/
def «80누223-2» : Facts := { date := 19820511, kind := .shareholder, shareholderAtDate := some true, insufficient := some true, groupRatio := some 4667, ownRatio := some 3333 }

/-- 82누129-1 (선고 19820914). 회사는 아들 박기수가 단독 출자한 사실상 1인 회사로 형식을 갖추려 원고를 주주로 등재했고 원고는 주주가 된 사실도 몰랐으며 경영에 관여하지 않았다. 형식상 주주에 불과해 과점주주가 아니라는 원심을 지지했다. -/
def «82누129-1» : Facts := { date := 19820914, kind := .shareholder, groupRatio := some 9250, ownRatio := some 250, nominalOnly := some true, actualControl := some false, related := some true }

/-- 82누291-1 (선고 19820928). 소외 회사가 유일한 재산을 처분하고 폐업상태에서 건설업면허만 양도한 이상 원고는 사업에 관한 모든 권리의무를 포괄 승계한 자가 아니라는 원심을 지지했다. -/
def «82누291-1» : Facts := { date := 19820928, kind := .transferee, transferOk := some false }

/-- 82누8-1 (선고 19820928). 원심은 납세의무 성립 당시 원고가 형식상 주주명부에 등재되었을 뿐 주주가 아니라고 인정했고, 대법원은 이 사실인정과 판단을 정당하다고 했다. -/
def «82누8-1» : Facts := { date := 19820928, kind := .shareholder, nominalOnly := some true, shareholderAtDate := some false }

/-- 82누192-1 (선고 19821214). 원고는 제조업장의 대지·공장·기계·비품 일체를 양수하여 같은 장소에서 동종 영업을 하였으므로 사업양수인이고, 별지 (1)~(4),(7),(8) 국세는 양도 당시 이미 부과된 사업 관련 국세이므로 원고 청구를 배척한 원심을 지지했다(원심의 '성립된 국세' 표현은 부적절하다고 지적). -/
def «82누192-1» : Facts := { date := 19821214, kind := .transferee, transferOk := some true }

/-- 82누192-2 (선고 19821214). 사업양도에 따른 자산양도에 대한 세금은 양도 당시 부과될 수 없고 양도인의 사업에 관하여 발생한 것도 아니므로 대상이 아니라는 원심을 지지하고 피고 상고를 기각했다. -/
def «82누192-2» : Facts := { date := 19821214, kind := .transferee, transferOk := some true }

/-- 82누136-1 (선고 19830222). 원심은 원고가 주주권을 은행에 위임하고 경영에 직접 참여하지 않았으므로 실질과세 원칙상 과점주주가 아니라고 보았다. 대법원은 원고가 형식상 주주가 아닌 실질 주주이고, 은행이 적법한 계약으로 관리권을 위임받아 주주권을 행사한 것이므로 원고는 은행을 통해 간접적으로 회사 운영을 실질 지배할 위치에 있었다며 파기환송했다. 지분율은 판결문상 '발행주식 2/3'를 -/
def «82누136-1» : Facts := { date := 19830222, kind := .shareholder, groupRatio := some 6667, ownRatio := some 6667, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true }

/-- 82누292-1 (선고 19830308). 사업장을 구성하는 일부 시설 또는 권리를 개별적으로 양수한 자는 포괄 승계자가 아니고 면허만의 양수는 '사업의 양도·양수'가 아니라는 원심을 지지하고, 면허 양수가 곧 건설업 양수라는 피고 주장을 배척했다. -/
def «82누292-1» : Facts := { date := 19830308, kind := .transferee, transferOk := some false }

/-- 82누359-1 (선고 19830308). 원심은 원고가 형식상 주주명부에 등재되었을 뿐 주주가 아니라고 인정하였고, 대법원은 채증법칙 위반이나 실질과세 원칙 법리오해가 없다고 했다. -/
def «82누359-1» : Facts := { date := 19830308, kind := .shareholder, nominalOnly := some true, shareholderAtDate := some false }

/-- 82누553-1 (선고 19830412). 면허 양도는 면허에 한정되고 사업장·시설·인원 인수가 포함되지 않았으므로 포괄 승계자가 아니라는 원심을 지지했다. -/
def «82누553-1» : Facts := { date := 19830412, kind := .transferee, transferOk := some false }

/-- 82누123-2 (선고 19830510). 원고들은 1976.9.6 자신들 주식을 포함한 발행주식 85%(85,050주)를 양도하여 1976.12.31 당시 과점주주가 아니었으므로 1976 사업연도분에 대한 납부고지가 위법하다는 원심을 지지하고 피고 상고를 기각했다. -/
def «82누123-2» : Facts := { date := 19761231, kind := .shareholder, shareholderAtDate := some false }

/-- 83누272-1 (선고 19830927). 회사는 박창소·김정태의 공동출자 회사로, 원고 이용하는 형식적 주주로 등재되었을 뿐 근무하거나 주주총회에 참석한 바 없고, 원고 이선화는 퇴사한 직원 명의 주식을 옮겨 등재받았을 뿐 실제 인수하지 않았다. 원고들이 주주가 아니라는 원심을 지지했다. -/
def «83누272-1» : Facts := { date := 19830927, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := some false }

/-- 83누503-1 (선고 19831108). 피고는 주주 조회 결과(송달불능·취득 부인 등)를 근거로 1978년 증자분이 위장분산이라 했으나, 원심은 이를 인정하기 미흡하여 최종 증자 당시 원고들 지분이 51%에 미달한다고 보았다. 대법원은 과점주주 여부의 입증책임은 과세관청에 있고, 증자등기의 진정성은 추정되며 송달불능·취득 부인만으로 주주명부가 허위라 볼 수 없다며 원심을 지지했다. -/
def «83누503-1» : Facts := { date := 19831108, kind := .shareholder, related := some true, insufficient := some true, groupRatio := some 3915 }

/-- 81누134-1 (선고 19831213). 원심은 포괄적 사업양수인으로 보아 일부만 취소했으나, 대법원은 포괄 승계란 사업시설뿐 아니라 상호·영업권·무체재산권·채권채무 등 일체의 인적·물적 권리의무를 양수하여 양도인과 동일시되는 정도로 법률상 지위를 승계하는 것이어야 하므로 위 사실만으로는 사업양수인이 아니라며 원고 패소부분을 파기환송했다. -/
def «81누134-1» : Facts := { date := 19831213, kind := .transferee, transferOk := some false }

/-- 83누607-1 (선고 19840124). 회사는 실질적으로 망 정승오의 1인 회사이고 원고는 설립요건을 갖추기 위해 출자한 것처럼 등재되었을 뿐 주주가 아니라는 원심을 지지했다. -/
def «83누607-1» : Facts := { date := 19840124, kind := .shareholder, nominalOnly := some true, shareholderAtDate := some false }

/-- 82누311-1 (선고 19840424). 원심은 전기공사업법 제11조에 따라 지위를 승계했다며 지정·납부고지를 정당하다고 했으나, 대법원은 위 사실만으로는 양도인과 동일시될 정도의 포괄 승계로 보기 어렵고, 장관 인가는 보충행위에 불과하여 인가만으로 사업양수인이라 단정할 수 없다며 법리오해·심리미진으로 파기환송했다. -/
def «82누311-1» : Facts := { date := 19840424, kind := .transferee, transferOk := some false }

/-- 84누202-1 (선고 19840612). 원고는 원영해의 형부, 김창갑은 원영해의 시숙이나 원고와 김창갑은 시행령 제20조의 특수관계인 범위에 속하지 않으므로 둘의 합계가 51% 이상이어도 원고는 제2차 납세의무자가 아니라는 원심을 지지했다. 원고가 이사로서 사용인 관계(제20조 제9호)라는 주장은 상고심에서 처음 제기된 새 사실이라 배척했다. 원고 지분 15%는 10,000주 중 1,500주에서 -/
def «84누202-1» : Facts := { date := 19840612, kind := .shareholder, ownRatio := some 1500, related := some false }

/-- 84누296-1 (선고 19840710). 원고는 위생·난방설비공사업 단종공사업 면허만 양수했으므로 사업에 관한 모든 권리의무를 포괄 승계한 자가 아니어서 사업양수인이 아니다. 같은 취지의 원심을 지지하고 피고 상고를 기각했다. -/
def «84누296-1» : Facts := { date := 19840710, kind := .transferee, transferOk := some false }

/-- 84누570-1 (선고 19841023). 원심은 원고(대표이사 김기봉의 조카사위)가 명의만 빌려준 형식상 주주라 보아 처분을 취소했다. 대법원은 주주이동명세서·주주명부·배당소득세 납부·감사 재임 등에 비추어 반증이 없는 한 원고는 주주 겸 감사이고 원심 채용 증거만으로 명의주주라 인정하기 미흡하다며 채증법칙 위반으로 파기환송했다(방향은 실질주주 쪽이나 실질 지배 여부는 환송심 판단). 지분율은 판 -/
def «84누570-1» : Facts := { date := 19841023, kind := .shareholder, groupRatio := some 7000, ownRatio := some 3250 }

/-- 84누560-1 (선고 19850213). 원고는 제1종 전기공사업면허와 공구 47종만 2,700만원에 양수하고 다른 사업시설이나 인적·물적 권리를 양수하지 않았으므로 사업양수인이 아니라는 원심을 지지했다. -/
def «84누560-1» : Facts := { date := 19850213, kind := .transferee, transferOk := some false }

/-- 84누688-1 (선고 19850312). 원심은 1982.6.30. 현재 발행주식 200,000주 중 원고 92,500주, 처 6,000주, 아우 6,000주로 51% 이상 과점주주라 인정하고, 처의 주식 양도 주장을 배척했으며 설사 양도되었더라도 양수인은 원고의 운전수로 시행령 제20조 제9호의 고용관계에 있는 특수관계인이라 과점주주 인정에 영향이 없다고 했다. 대법원은 이를 지지했다. 지분율은 -/
def «84누688-1» : Facts := { date := 19820630, kind := .shareholder, groupRatio := some 5225, ownRatio := some 4625, nominalOnly := some false, related := some true, shareholderAtDate := some true }

/-- 85누55-1 (선고 19850528). 소외 한순흥이 자기 계산과 책임으로 회사를 설립하면서 설립요건을 갖추려 원고들을 형식상 주주로 등재했을 뿐 원고들은 출자·경영참여·주주권 행사를 한 바 없어 주주가 아니라는 원심을 지지했다. -/
def «85누55-1» : Facts := { date := 19850528, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := some false }

/-- 84누674-1 (선고 19850611). 원고는 1981.8.4. 소외 회사로부터 공장부지와 건물, 기계설비만 매수했을 뿐 인적·물적 권리의무를 포괄 인수하지 않았으므로 사업양수인이 아니라는 원심을 지지했다. -/
def «84누674-1» : Facts := { date := 19850611, kind := .transferee, transferOk := some false }

/-- 85누63-1 (선고 19850611). 주된 납세의무 성립 당시 원고는 주주명부에 형식상 등재되어 있었을 뿐 실제 주주가 아니라는 원심 인정을 지지하고 과점주주를 전제로 한 처분이 위법하다고 했다. -/
def «85누63-1» : Facts := { date := 19850611, kind := .shareholder, nominalOnly := some true, shareholderAtDate := some false }

/-- 85누99-1 (선고 19850709). 납세의무성립일 현재 발행주식 20,000주 중 원고 200주, 동생 13,000주 등이었으나, 동생이 설립형식을 갖추려 농사짓는 형인 원고 이름으로 200주를 인수·등재하고 감사로 등기했을 뿐 원고는 권한을 행사하거나 경영에 참여한 바 없다. 대법원은 원고가 실질 지배 지위에 있지 않아 과점주주가 아니라며 지정처분을 취소한 원심을 지지했다. 지분율은 주식수 -/
def «85누99-1» : Facts := { date := 19850709, kind := .shareholder, groupRatio := some 6600, ownRatio := some 100, nominalOnly := some true, actualControl := some false, related := some true }

/-- 84누609-1 (선고 19850723). 목적사업의 일부인 전기공사업면허와 공구 일체만 양수한 원고는 포괄 승계자가 아니고, 전기공사업법 제11조 제1항의 권리의무 승계 규정은 전기공사업법상 권리의무 승계를 뜻할 뿐 사업의 포괄 양수로 의제하는 취지가 아니라며 원심을 지지했다. -/
def «84누609-1» : Facts := { date := 19850723, kind := .transferee, transferOk := some false }

/-- 85누392-1 (선고 19850723). 원고는 1982.11.22. 의약품제조허가와 안양공장 기계시설 등 재산을 2억2천만원에 양수하고 사업 관련 부채 약 2억7천5백만원은 제외했으므로 사업양수인으로 보기 어렵다는 원심을 지지했다. -/
def «85누392-1» : Facts := { date := 19850723, kind := .transferee, transferOk := some false }

/-- 84누513-1 (선고 19851022). 원고는 건설업면허와 미결공사 권리의무 및 기술자 등만 인수했고 출자증권, 다른 사업 권리, 제세공과금, 하자책임 등 채권·채무는 인수하지 않았으므로 포괄 사업양수인이 아니라는 원심을 지지했다. -/
def «84누513-1» : Facts := { date := 19851022, kind := .transferee, transferOk := some false }

/-- 84누722-1 (선고 19851112). 소외 회사는 김달곤이 주금 전액을 단독 불입한 실질 1인 회사이고, 직원인 원고(김달곤 전처의 동생)는 증자 시 신주 600주를 인수한 양 등재되었을 뿐 주금 납입·주주총회 참석 등 경영 참가가 없어 주주가 아니라는 원심을 지지했다. -/
def «84누722-1» : Facts := { date := 19851112, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := some false }

/-- 85누662-1 (선고 19851112). 원고는 제1종 전기공사업면허만 3,700만원에 양수하고 다른 사업시설이나 인적·물적 권리를 양수하지 않았으므로 사업양수인이 아니라는 원심을 지지했다. -/
def «85누662-1» : Facts := { date := 19851112, kind := .transferee, transferOk := some false }

/-- 85누19-1 (선고 19851210). 주주명부상 70,000주 중 대표이사 30,000주, 원고2(친형) 8,000주, 원고1(매형) 7,000주로 등재되고 임원으로 등기되었으나, 회사는 대표이사 1인 회사이고 원고들은 해외 취업 전기공으로 출자·주주권 행사·배당·경영참여가 없었다. 대법원은 과점주주로 보기 어렵다는 원심을 지지했다. group_ratio는 주식수로 계산(64.29%)했고 원고 -/
def «85누19-1» : Facts := { date := 19851210, kind := .shareholder, groupRatio := some 6429, nominalOnly := some true, actualControl := some false, related := some true }

/-- 85누405-1 (선고 19851210). 원고는 1982.1.1. 주식 60,000주를 대표이사에게 양도했고 체납 국세(1982년 사업실적에 따른 부가가치세·법인세·갑근세 등)의 납세의무성립일은 적어도 1982.1.2. 이후이므로 성립일 현재 원고는 주주가 아니다. 과점주주 여부는 법인의 납세의무 성립일 기준이라는 원심을 지지했다. -/
def «85누405-1» : Facts := { date := 19851210, kind := .shareholder, nominalOnly := some false, shareholderAtDate := some false }

/-- 85누813-1 (선고 19860121). 소외인이 자기 계산과 책임으로 회사를 설립하며 원고들을 형식상 주주로, 원고1을 이사·원고2를 감사로 등재했을 뿐 원고들은 출자·경영참여·권한 행사가 없어 주주가 아니라는 원심을 지지했다. -/
def «85누813-1» : Facts := { date := 19860121, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := some false }

/-- 85누585-1 (선고 19860211). 원고1은 대주주 겸 대표이사였으나 납세의무 성립일 약 2년 전 경영에서 물러났고, 약 3개월 전인 1982.7.14. 원고들의 주식 전부와 경영권을 양도했다(다른 원고들은 원고1의 사촌·아들로 형식상 주주이고 경영 관여 없음). 대법원은 원고들이 과점주주가 아니라는 원심을 지지했다. 주된 납세의무 성립일은 판결문에 특정되지 않았다. -/
def «85누585-1» : Facts := { date := 19860211, kind := .shareholder, actualControl := some false, related := some true, shareholderAtDate := some false }

/-- 86누6-1 (선고 19860311). 소외인이 설립요건을 갖추려고 처남인 원고를 형식상 주주로 등재하고 이사로 등기했을 뿐 원고는 다른 직종에 근무하며 권한 행사나 경영 참여가 없었다는 원심을 지지했다. -/
def «86누6-1» : Facts := { date := 19860311, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := none }

/-- 86누39-1 (선고 19860610). 납세의무 성립 당시 원고들은 주주명부에 형식상 등재되었을 뿐 실제 주주가 아니라는 원심을 지지했다. -/
def «86누39-1» : Facts := { date := 19860610, kind := .shareholder, nominalOnly := some true, shareholderAtDate := some false }

/-- 86누105-1 (선고 19860708). 원고들은 주금을 납입하거나 회사운영에 관여하는 등 주주권을 행사한 사실이 없어 법인 운영을 실질 지배할 위치에 있지 않았다는 원심을 지지했다. -/
def «86누105-1» : Facts := { date := 19860708, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := none }

/-- 86누146-1 (선고 19860722). 원고들은 각 20% 출자한 유한책임사원으로 무한책임사원 유순자와 특수관계에 있으나, 특수관계는 주주 또는 유한책임사원과의 관계로 정하므로 무한책임사원과의 관계는 합산 근거가 되지 않는다. 유한책임사원 상호간에는 원고 이종태·김수웅 사이에만 특수관계가 있어 누구도 51%를 넘지 못한다는 원심을 지지하고, 무한책임사원 포함 60%를 주장한 피고 상고를 배척했다 -/
def «86누146-1» : Facts := { date := 19860722, kind := .shareholder, ownRatio := some 2000, nominalOnly := some false, groupRatio := some 4000 }

/-- 86누167-1 (선고 19860722). 원심은 주주명부상 3,000주 주주이고 특수관계자 합계가 51%를 넘는다며 과점주주로 보았다. 대법원은 원고의 투자·배당·권리행사 등 실질 지배를 인정할 자료가 없고 대표이사의 세무서 진술서도 믿기 어려우며 과점주주 요건사실의 입증책임은 과세관청에 있다고 하여 원고 패소부분을 파기환송했다(대법원 법리 방향은 불성립). -/
def «86누167-1» : Facts := { date := 19860722, kind := .shareholder, nominalOnly := some true, actualControl := some false, related := some true }

/-- 86누167-2 (선고 19860722). 1979·1980년도에는 주주명부상 원고가 주주가 아니었음이 분명하다는 원심을 지지하고 피고 상고를 기각했다. -/
def «86누167-2» : Facts := { date := 19860722, kind := .shareholder, shareholderAtDate := some false }

/-- 86누167-3 (선고 19860722). 1983년도에는 원고가 3,000주 주주로 기재되어 있으나 특수관계인 보유주식을 합해도 51%에 미달한다는 원심을 지지하고 피고 상고를 기각했다. -/
def «86누167-3» : Facts := { date := 19860722, kind := .shareholder, related := some true }

/-- 86누255-1 (선고 19861028). 원고는 시설물 일체를 1억6천만원에 양수했으나 임대차는 새로 체결하고 외상매출·매입금과 종업원 관계를 인수하지 않아 영업용 재산만 양수한 것이므로 사업양수인이 아니라는 원심을 지지했다. -/
def «86누255-1» : Facts := { date := 19861028, kind := .transferee, transferOk := some false }

/-- 86누397-1 (선고 19861028). 원고는 1984.11.10. 가스충전업 허가권만 양수했고, 토지·건물·시설은 원래 제3자 소유로 새로 임차했으며 종업원도 새 고용계약을 체결했으므로 포괄 승계자가 아니라는 원심을 지지했다. -/
def «86누397-1» : Facts := { date := 19861028, kind := .transferee, transferOk := some false }

/-- 85누893-1 (선고 19861111). 원고는 소외 회사로부터 건설설비면허만 양수하고 그 밖의 사업상 권리는 승계하지 않았다. 대법원은 면허만의 양수는 사업의 포괄 양수가 아니므로 제2차 납세의무자가 아니라는 원심을 지지하고 피고 상고를 기각했다. -/
def «85누893-1» : Facts := { date := 19861111, kind := .transferee, transferOk := some false }

/-- 86누175-1 (선고 19861125). 소외 김인수가 자기 계산으로 회사를 설립하면서 매제인 원고를 형식상 주주명부에 올렸을 뿐 원고는 출자·경영참여·주주권 행사를 한 일이 없다. 원심은 원고가 주주가 아니라고 보아 부과처분을 위법하다 했고 대법원이 이를 지지했다. -/
def «86누175-1» : Facts := { date := 19861125, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 86누74-1 (선고 19861209). 이복례가 단독출자로 회사를 설립·운영하면서 주식 분산 목적으로 아들, 딸, 사위, 외손자, 동생 등(원고들 포함) 명의를 주주명부에 등재했을 뿐 원고들은 주금 납입이나 회사운영 관여가 없었다. 원심은 과점주주 전제의 부과처분과 압류처분을 위법하다 했고 대법원이 지지했다. -/
def «86누74-1» : Facts := { date := 19861209, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 86누300-1 (선고 19861223). 신찬문이 실질적 1인 회사를 운영하며 매부인 원고를 임의로 주주명부에 기재했고, 원고는 등재 사실도 몰랐고 주주로 행세하거나 배당을 받은 적이 없다. 대법원은 과점주주 전제의 관세 부과처분을 위법하다 한 원심을 지지했다. -/
def «86누300-1» : Facts := { date := 19861223, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 86누727-1 (선고 19870120). 대표이사가 원고 승낙 없이 1983.1.17. 원고를 주식 3,000주의 주주로 주주명부에 형식상 등재했을 뿐 원고는 주주권 행사나 경영 참여가 없었다. 대법원은 과세처분을 위법하다 한 원심을 지지했다. -/
def «86누727-1» : Facts := { date := 19870120, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 86누605-1 (선고 19870224). 원고는 1983.10.25. 계약으로 소외 회사의 토목·건축 건설업면허와 일부 채무, 하자보증책임만 인수했다. 대법원은 포괄 양수인으로 볼 수 없다는 원심을 지지했다. -/
def «86누605-1» : Facts := { date := 19870224, kind := .transferee, transferOk := some false }

/-- 86누747-1 (선고 19870224). 원심은 원고 이영원이 대여금 담보로 주식을 받았고 1980.1.경 양도해 형식상 주주에 불과하다고 했으나, 대법원은 원고 스스로 대여금을 출자전환해 주식을 인수했다고 진술한 점, 양도 인정 증거의 모순 등을 들어 채증법칙 위배로 파기환송했다. 납세의무성립일(1982.6.30. 부가가치세, 1982.12.31. 법인세·방위세)까지 양도가 인정되지 않으면 진정 -/
def «86누747-1» : Facts := { date := 19820630, kind := .shareholder, nominalOnly := some false }

/-- 86누747-2 (선고 19870224). 원고 이영원이 750주를 처인 원고 이정수 모르게 그 명의로 등재했고(증자로 2,500주) 이정수는 납세의무성립일까지 이를 몰랐다. 대법원은 형식상 등재된 자로서 과점주주가 아니라는 원심을 지지하여 이 부분 상고를 기각했다. -/
def «86누747-2» : Facts := { date := 19820630, kind := .shareholder, nominalOnly := some true, related := some true }

/-- 86누699-1 (선고 19870414). 원고의 동생이 전액 출자로 회사를 설립하고 친족 명의로 주식을 위장분산했으며 원고를 승낙 없이 공동대표이사로 등기했을 뿐 원고는 주금 납입이나 회사운영 관여가 없었다. 대법원은 과세처분을 위법하다 한 원심을 지지했다. -/
def «86누699-1» : Facts := { date := 19870414, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 87누36-2 (선고 19870428). 원고가 소외 문성종합건설로부터 건설업면허만 양수한 데 불과하여 사업양수인이 아니라는 원심을 지지했다. -/
def «87누36-2» : Facts := { date := 19870428, kind := .transferee, transferOk := some false }

/-- 87누215-1 (선고 19870609). 원고들은 체납국세의 납세의무성립일 이전인 1982.7.12. 소유 주식 전부와 경영권을 홍일장에게 양도했다. 대법원은 원고들이 제2차 납세의무를 지는 과점주주가 아니라는 원심을 지지했다. -/
def «87누215-1» : Facts := { date := 19870609, kind := .shareholder, actualControl := some false, shareholderAtDate := some false }

/-- 87누938-1 (선고 19871222). 재미교포인 원고의 동생이 증자 때마다 원고 모르게 원고 명의로 인수한 것으로 세무신고했을 뿐 원고는 주금 납입·주주권 행사가 없었고, 비상장법인이다. 더욱이 1985년 9월 수시분(1983년 귀속) 외의 납세의무성립일에는 1984.6.23. 주식이 이미 타인에게 양도된 상태였다. 대법원은 과세처분을 위법하다 한 원심을 지지했다. -/
def «87누938-1» : Facts := { date := 19871222, kind := .shareholder, listed := some false, nominalOnly := some true, actualControl := some false }

/-- 88누803-1 (선고 19880510). 원고가 임대한 나이트클럽을 임차인 최인규가 경영하다 기간만료로 반환했고 원고는 경영하지 않고 시설수리 후 재임대했다. 대법원은 원고가 최인규의 사업양수인이 아니라는 원심을 지지했다. -/
def «88누803-1» : Facts := { date := 19880510, kind := .transferee, transferOk := some false }

/-- 88누1653-1 (선고 19890214). 원고는 전세여객자동차운송사업면허(21대)와 노후차 8대를 3억7천만원에 양수하고 46명 중 6명만 신규채용 형식으로 인수했다. 대법원은 담세력 있는 조직적 경영단위인 기업체의 포괄 이전이 아니어서 사업양수인이 아니라는 원심을 지지했다. -/
def «88누1653-1» : Facts := { date := 19890214, kind := .transferee, transferOk := some false }

/-- 88누10961-1 (선고 19890725). 원고 법인(주식회사 명성)은 납세의무성립일 1984.12.31. 현재 소외 명성식품 주식의 50/100을, 원고 법인의 대표이사이자 1인 주주인 김철호가 21.25/100을 실질 소유하여 합계 71.25/100이었다. 그러나 그 전인 1984.2.28. 원고 법인에 정리절차개시결정이 되었다면 관리권이 관리인에게 전속하여 김철호는 주주권을 행사할 수 없으므로 -/
def «88누10961-1» : Facts := { date := 19841231, kind := .shareholder, groupRatio := some 7125, ownRatio := some 5000, actualControl := some false, shareholderAtDate := some true }

/-- 88누9268-1 (선고 19891128). 원고 학교법인은 소외 동경물산 총발행주식 250,000주 중 130,000주를 기본재산으로 보유하다 1982.5.6. 무상양도했으나 감독청 허가가 없어 처분은 무효다. 회사 운영에 실질적으로 관여한 적이 없어도 51% 이상을 보유하고 있었으므로 운영을 실질적으로 지배할 수 있는 위치에 있어 과점주주로서 제2차 납세의무를 부담한다며, 과점주주가 아니라고 한  -/
def «88누9268-1» : Facts := { date := 19891128, kind := .shareholder, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true, groupRatio := some 5200, ownRatio := some 5200 }

/-- 89누3748-1 (선고 19891128). 남대문상가 합명회사는 사업 폐지 없이 1983.12.2. 대봉특수산업에 합병·등기되어 법인세·부가가치세 납세의무성립일은 그날인데, 원고는 1983.8.17. 퇴사했다. 납세의무성립일 현재 사원이 아닌 원고에 대한 제2차 납세의무 부과처분을 위법하다 한 원심을 지지했다(제39조 제1호 무한책임사원). -/
def «89누3748-1» : Facts := { date := 19831202, kind := .shareholder, shareholderAtDate := some false }

/-- 89누4956-1 (선고 19891128). 원고의 형 백석우가 사실상 1인 회사인 주식회사 동우를 설립하며 100,000주 중 원고 명의 5,000주 등으로 분산 기재했으나 주금은 전액 형이 납입했고, 증자 시 원고 명의 주식 증가도 형식상일 뿐이며 원고는 주주권 행사·경영 참여가 없었다. 대법원은 부과처분을 위법하다 한 원심을 지지했다. -/
def «89누4956-1» : Facts := { date := 19891128, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 88누9909-1 (선고 19891212). 원고의 매부 3인이 실질 출자해 회사를 설립하면서 상법상 요건을 갖추려 원고를 발기인·주주로 형식상 등재했고 원고는 다른 회사 사원으로 근무하며 주식 인수·경영 참여가 없었다. 발기인·주주명부·감사 등기만으로는 과점주주로 볼 수 없다는 원심을 지지했다. -/
def «88누9909-1» : Facts := { date := 19891212, kind := .shareholder, nominalOnly := some true, actualControl := some false }

/-- 89누6327-1 (선고 19891212). 원고는 소외 제일종합건설로부터 건설면허를 양수했으나 소외 회사는 법인으로 존속하며 소송을 하고 있고 시공 중 공사도 승계하지 않았다. 면허만 양수했을 뿐 포괄 양수가 아니라는 원심을 지지했다. -/
def «89누6327-1» : Facts := { date := 19891212, kind := .transferee, transferOk := some false }

/-- 89누8118-1 (선고 19900309). 원고는 주식회사 진양아케이트의 감사로 등재되고 발행주식 62,000주 중 7,500주의 주주로 기재되었으나, 대표이사인 아버지가 친척들이 주식을 나눠 가진 것처럼 꾸민 것일 뿐 원고는 주주권 행사·경영 참여가 없었다. 대법원은 지정처분을 위법하다 한 원심을 지지했다. -/
def «89누8118-1» : Facts := { date := 19900309, kind := .shareholder, nominalOnly := some true, actualControl := some false, related := some true }

/-- 89누1414-1 (선고 19900413). 신일중건설의 실질 소유자가 원고들 모르게 원고들을 주주명부에 등재한 사실을 인정하여 원고들을 주주로 볼 수 없다는 원심을 지지했다. -/
def «89누1414-1» : Facts := { date := 19900413, kind := .shareholder, nominalOnly := some true }

/-- 89누8262-1 (선고 19900427). 주주명부상 원고 15%, 원고의 동서 소외 1이 65%, 소외 1의 처와 원고의 동서 소외 3이 각 10%였다. 원심은 소외 1 등의 증언만으로 원고를 명목상 주주로 보았으나, 대법원은 원고가 발기인으로 정관에 서명날인하고 이사로 상근했다는 진술, 4,500주 주주 기재와 증자대금 배당 결과 등 반대 자료를 배척하지 않은 채증법칙 위배·심리미진으로 파기환송 -/
def «89누8262-1» : Facts := { date := 19900427, kind := .shareholder, ownRatio := some 1500, groupRatio := some 10000 }

/-- 90누1892-1 (선고 19900828). 원고는 소외 아진물산의 사업체를 5천만원에 매수하면서 임차권 승계, 채무 8,160만원 중 5천만원 인수·상계, 공장건물·기계·전화가입권·차량 임차 승계, 근로자를 신규채용 형식으로 고용하고 같은 사업자로 등록했다. 대법원은 사업양수인에 해당한다는 원심을 지지하여 원고 상고를 기각했다. -/
def «90누1892-1» : Facts := { date := 19900828, kind := .transferee, transferOk := some true }

/-- 90누1892-3 (선고 19900828). 1987년 2기분 부가가치세 중 사업양도·양수 후 경정처분으로 증액된 16,836,480원은 양도 당시 부과되어 있던 세금이 아니므로 원고에게 제2차 납세의무를 지울 수 없다는 원심을 지지하여 피고 상고를 기각했다. -/
def «90누1892-3» : Facts := { date := 19900828, kind := .transferee, transferOk := some true }

/-- 90누1083-1 (선고 19900911). 출자자의 제2차 납세의무는 상법상 주주 유한책임 원칙의 예외이므로 과점주주는 법인의 체납세액 전액에 대해 책임을 진다고 보았다. 과점주주 각자가 체납세액 전부에 대해 제2차 납세의무를 진다고 한 원심을 정당하다고 지지하고 원고의 상고를 기각하였다. -/
def «90누1083-1» : Facts := { date := 19900911, kind := .shareholder }

/-- 90누4235-1 (선고 19900928). 합자회사의 무한책임사원(제39조 제1호) 사안. 원고는 1986. 1. 5. 지분을 양도하고 사실상 퇴사하여 이후 업무집행 등 운영에 관여하지 않았으므로, 등기부상 무한책임사원·대표사원으로 남아 있고 신고서에 명의가 쓰였더라도 그 후 성립한 부가가치세 등에 대해 제2차 납세의무를 지지 않는다고 본 원심을 지지하여 피고 상고를 기각하였다. -/
def «90누4235-1» : Facts := { date := 19900928, kind := .shareholder, nominalOnly := some true, actualControl := some false, shareholderAtDate := some false }

/-- 89누7979-1 (선고 19901023). 합명회사가 1983. 12. 2. 합병되어 같은 날 합병등기가 되었으므로 법인세·부가가치세 납세의무성립일은 합병등기일인데, 원고들은 그 전인 1983. 8. 17. 퇴사하여 성립일 현재 사원이 아니었다. 이들을 제2차 납세의무자로 지정한 처분이 위법하다는 원심을 지지하였다(무한책임사원, 제39조 제1호). -/
def «89누7979-1» : Facts := { date := 19831202, kind := .shareholder, shareholderAtDate := some false }

/-- 90누7821-1 (선고 19910611). 회사는 소외인이 혼자 자금으로 설립해 주식 전부를 실질 소유하고, 그 처남·외사촌인 원고들은 발기인 수를 채우려 명의만 빌려주었을 뿐 주식 취득·운영 관여·배당이 없었다. 이런 형식상 주주에게 과점주주로서 제2차 납세의무를 지울 수 없다는 원심을 지지하여 피고 상고를 기각하였다. -/
def «90누7821-1» : Facts := { date := 19910611, kind := .shareholder, nominalOnly := some true, actualControl := some false, related := some true }

/-- 91누1721-2 (선고 19910723). 원고 2가 출자·운영 관여가 없는 형식상 주주에 불과하다는 주장을 인정하지 않은 원심을 수긍하였다. 과세관청이 주주명부 등으로 일응 입증하면 명의도용·형식주주라는 사실은 제2차 납세의무를 면하려는 자가 입증해야 한다고 하였다. -/
def «91누1721-2» : Facts := { date := 19910723, kind := .shareholder, nominalOnly := some false }

/-- 91누8999-1 (선고 19911126). 사업 양도·양수 당시 이미 부과되어 있던 국세에 대해서만 양수인이 제41조의 제2차 납세의무를 지므로, 양도·양수 후 양도인에게 부과된 국세·가산금·체납처분비는 양수인에게 지울 수 없다고 한 원심을 지지하여 피고 상고를 기각하였다. -/
def «91누8999-1» : Facts := { date := 19911126, kind := .transferee, transferOk := some false }

/-- 92누10906-1 (선고 19921211). 원고 1, 2는 납세의무성립일 현재 주주명부상 주주이고 법인등기부상 이사·감사로 취임해 있었으며, 운영에 관여한 바 없다는 친척 등 증인의 증언은 믿기 어렵다고 보아 과점주주라고 한 원심을 지지하였다. 과점주주 입증책임에 관한 91누1721 법리를 재확인하였다. -/
def «92누10906-1» : Facts := { date := 19921211, kind := .shareholder, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true }

/-- 92누10906-2 (선고 19921211). 원고 3은 주주명부에 등재된 사실만 인정될 뿐 회사 운영에 참가하는 등 실질적으로 지배할 위치에 있었다고 볼 증거가 없어 과점주주가 아니라는 원심을 지지하고 피고 상고를 기각하였다. -/
def «92누10906-2» : Facts := { date := 19921211, kind := .shareholder, actualControl := some false }

/-- 92누10210-1 (선고 19930511). 원고가 세홍연마의 과점주주라고 본 원심의 사실인정을 수긍하고 원고의 채증법칙 위반 주장을 배척하였다. -/
def «92누10210-1» : Facts := { date := 19930511, kind := .shareholder }

/-- 92누10210-3 (선고 19930511). 청우연마의 1988년 제2기 부가가치세는 1989. 2. 16. 이후 납부고지되었고 사업양수는 1989. 1.경이므로 양수 후 부과된 국세여서 양수인 세홍연마에 제2차 납세의무를 지울 수 없고, 따라서 그 과점주주인 원고도 책임이 없다. 원고에 대한 고지가 위법하다는 원심 결론을 유지하고 피고 상고를 기각하였다. -/
def «92누10210-3» : Facts := { date := 19930511, kind := .transferee, transferOk := some false }

/-- 93누23411-1 (선고 19940311). 원심은 1991사업연도 주식이동상황명세서(원고 1 3,500주 등 집단 70%)에 근거해 1992. 3. 15. 양도 주장을 배척했으나, 그 명세서는 1991사업연도 이동만 나타내 1992. 3. 15. 양도 여부에 증거가치가 없고, 회사양도계약서·주식양도증서 등 처분문서를 합리적 이유 없이 배척한 것은 채증법칙 위반이라 하여 파기환송하였다. 대법원 방향은 -/
def «93누23411-1» : Facts := { date := 19920331, kind := .shareholder, groupRatio := some 7000, ownRatio := some 3500 }

/-- 93누23411-2 (선고 19940311). 원고 2, 3은 각 500주로 등재되었으나, 관리과장 증언에 따르면 주금 납입·주주총회 통지·배당이 전혀 없고 각자 택시운전사·재단 직원으로 생업에 종사했다. 감사 등기만으로 실질 지배 위치를 단정할 수 없는데도 원심이 증언을 배척한 것은 채증법칙 위반이라 하여 파기환송하였다. 대법원 방향은 형식상 주주(불성립)이다. -/
def «93누23411-2» : Facts := { date := 19920331, kind := .shareholder, groupRatio := some 7000, ownRatio := some 500, related := some true }

/-- 94누7997-1 (선고 19950120). 원고들이 납세의무성립일 현재 범아관광의 실질 주주로서 운영을 지배할 위치에 있었다고 보고, 주식을 봉명에 양도해 형식 주주로 남았다거나 원고 2, 3, 4가 명의수탁자라는 주장을 배척한 원심을 수긍하였다. 입증책임 법리를 재확인하였다. -/
def «94누7997-1» : Facts := { date := 19950120, kind := .shareholder, nominalOnly := some false, shareholderAtDate := some true, actualControl := some true }

/-- 94누7997-2 (선고 19950120). 실질 주주라면 경영권을 봉명측에 넘기고 직접 관여하지 않았더라도 봉명을 통해 간접적으로 운영을 실질 지배할 위치에 있었다고 보아 과점주주라고 하였다. 대표이사가 아닌 원고들도 과점주주로 인정한 원심에 이유모순이 없다고 하였다. -/
def «94누7997-2» : Facts := { date := 19950120, kind := .shareholder, nominalOnly := some false, actualControl := some true, shareholderAtDate := some true }

/-- 94누13077-1 (선고 19950324). 과점주주 해당 여부는 회사정리절차 중 등 특단의 사정이 없는 한 진실로 과반수 주식 소유집단의 일원인지로 판단하고, 경영 관여가 없어도 과점주주가 아니라고 할 수 없다. 원고들이 명의도용·차명 등 특별한 사정을 입증하지 못했다며 제2차 납세의무를 인정한 원심을 지지하였다. 이 해석이 헌법 규정에 위반되지 않는다고 하였다. -/
def «94누13077-1» : Facts := { date := 19950324, kind := .shareholder, nominalOnly := some false }

/-- 94누14001-1 (선고 19951012). 원고가 일흥토건·상평메디플랜의 적법한 대표이사로 재직했고 그 당시 회사들이 제출한 주식이동상황명세서에 과점주주로 기재된 이상 과점주주 입증이 있고, 명의도용·형식상 주주라는 특별한 사정의 증거가 없다며 제2차 납세의무를 인정한 원심을 지지하였다. -/
def «94누14001-1» : Facts := { date := 19951012, kind := .shareholder, nominalOnly := some false, actualControl := some true }

/-- 95누13203-1 (선고 19951222). 과점주주 여부는 진실로 과반수 주식 소유집단의 일원인지로 판단하고 경영 관여가 없어도 무방하며, 명의도용·차명 등 사정은 명의자가 입증해야 한다. 원고들의 증거만으로는 특별한 사정을 인정하기 부족하다며 제2차 납세의무를 인정한 원심을 지지하였다. -/
def «95누13203-1» : Facts := { date := 19951222, kind := .shareholder, nominalOnly := some false }

/-- 95누14756-2 (선고 19960223). 징수부족액은 주된 납세의무가 체납된 이상 현실로 체납처분을 집행해 구체적으로 생길 필요는 없고 체납처분을 하면 객관적으로 생길 것으로 인정되면 족하다고 한 원심을 지지하여 무효확인 청구를 배척한 결론을 유지하였다. -/
def «95누14756-2» : Facts := { date := 19920930, kind := .shareholder, insufficient := some true }

/-- 95누14770-1 (선고 19961206). 주식이동상황명세표 등에 의해 원고 2, 3이 과점주주에 해당하고, 원고 2가 다른 회사 임원이라거나 원고 3이 가정주부라는 점만으로 차명 등재라 할 수 없다는 원심을 지지하였다. -/
def «95누14770-1» : Facts := { date := 19961206, kind := .shareholder, nominalOnly := some false }

/-- 95누14770-4 (선고 19961206). 제39조 제2호의 과점주주가 수인이면 각자 독립하여 법인 체납세액 전액에 대해 제2차 납세의무를 지므로 민법 제408조에 따른 분별의 이익이 없고, 이 해석이 조세법률주의·재산권 보장·평등원칙에 반하지 않는다고 한 원심을 지지하였다. -/
def «95누14770-4» : Facts := { date := 19961206, kind := .shareholder }

/-- 97누17469-1 (선고 19980313). 사업양수 여부는 시행령 제22조에 따라 사업장별로 판단하므로, 원고가 별도 사업자등록된 소외 회사의 14개 지점을 양수하고 인수채무 공제 대금을 지급하며 직원을 채용한 이상 각 지점에 관해 양도인과 동일시되는 지위를 승계하였다. 양수 동기나 결손은 처분의 적법성에 영향이 없다며 원심을 지지하였다. -/
def «97누17469-1» : Facts := { date := 19980313, kind := .transferee, transferOk := some true }

/-- 95누15704-1 (선고 19980324). 사업양수인의 제2차 납세의무는 제도 취지와 실질적 조세법률주의에 비추어 양수재산 가액을 한도로 하므로 이를 초과해도 책임진다는 원심 설시는 잘못이나, 양수재산 74,992,436원 범위 내인 43,838,110원 고지는 적법하다는 결론은 정당하다고 하였다. -/
def «95누15704-1» : Facts := { date := 19980324, kind := .transferee, transferOk := some true }

/-- 97누5930-1 (선고 19981013). 비상장 소외 회사 주식을 원고 2 36.36%, 그 아버지 원고 1과 동생 원고 3이 각 18.18% 소유한 사안. 원심은 과점주주집단의 일원이라는 이유로 원고 1의 책임을 인정했으나, 1993. 12. 31. 개정법 (나)목은 과점주주 개개인이 경영에 관여해 사실상 지배했는지로 판단해야 하므로 지분 등재와 공동 경영 사실만으로는 단정할 수 없다며 심리미진 -/
def «97누5930-1» : Facts := { date := 19981013, kind := .shareholder, ownRatio := some 1818, listed := some false, related := some true, groupRatio := some 7273 }

/-- 98두12062-1 (선고 19981208). (다)·(라)목은 헌법재판소 위헌결정(97헌가13)으로 효력을 잃었고 원고 2, 3은 최대주주가 아니어서 (나)목 해당 여부만 문제된다. 대표이사 소외 2의 아들로서 이사로 등재되고 소외 2가 횡령한 회사 재산을 함께 생활비로 썼다는 사실만으로는 경영을 사실상 지배했다고 보기 어려운데, 과점주주라는 이유만으로 책임을 인정한 원심을 파기환송하였다(대법원 방향 -/
def «98두12062-1» : Facts := { date := 19981208, kind := .shareholder, groupRatio := some 10000, nominalOnly := some false, actualControl := some false, related := some true }

/-- 98두12062-2 (선고 19981208). 원고 1은 처인 소외 2와 함께 회사 주식 전부를 인수한 과점주주이자 감사로서, 회사 자금 10억 원으로 본인 명의 빌딩을 매수하고 본점을 그곳으로 옮기며 근저당 피담보채무를 인수하는 등 처와 함께 경영을 사실상 지배하는 지위에 있었다고 보아 원심 결론을 유지하고 상고를 기각하였다. -/
def «98두12062-2» : Facts := { date := 19981208, kind := .shareholder, groupRatio := some 10000, ownRatio := some 2860, nominalOnly := some false, actualControl := some true, related := some true }

theorem «78누107-1_ok» : calibrated «78누107-1» = liable := by decide
theorem «79누81-1_ok» : calibrated «79누81-1» = notLiable := by decide
theorem «79누181-1_ok» : calibrated «79누181-1» = notLiable := by decide
theorem «79누181-3_ok» : calibrated «79누181-3» = liable := by decide
theorem «80누150-1_ok» : calibrated «80누150-1» = liable := by decide
theorem «80누150-3_fail» : calibrated «80누150-3» ≠ notLiable := by decide
theorem «79누447-1_ok» : calibrated «79누447-1» = liable := by decide
theorem «80누403-1_ok» : calibrated «80누403-1» = notLiable := by decide
theorem «80누500-1_ok» : calibrated «80누500-1» = notLiable := by decide
theorem «80누223-2_ok» : calibrated «80누223-2» = notLiable := by decide
theorem «82누129-1_ok» : calibrated «82누129-1» = notLiable := by decide
theorem «82누291-1_ok» : calibrated «82누291-1» = notLiable := by decide
theorem «82누8-1_ok» : calibrated «82누8-1» = notLiable := by decide
theorem «82누192-1_ok» : calibrated «82누192-1» = liable := by decide
theorem «82누192-2_fail» : calibrated «82누192-2» ≠ notLiable := by decide
theorem «82누136-1_ok» : calibrated «82누136-1» = liable := by decide
theorem «82누292-1_ok» : calibrated «82누292-1» = notLiable := by decide
theorem «82누359-1_ok» : calibrated «82누359-1» = notLiable := by decide
theorem «82누553-1_ok» : calibrated «82누553-1» = notLiable := by decide
theorem «82누123-2_ok» : calibrated «82누123-2» = notLiable := by decide
theorem «83누272-1_ok» : calibrated «83누272-1» = notLiable := by decide
theorem «83누503-1_ok» : calibrated «83누503-1» = notLiable := by decide
theorem «81누134-1_ok» : calibrated «81누134-1» = notLiable := by decide
theorem «83누607-1_ok» : calibrated «83누607-1» = notLiable := by decide
theorem «82누311-1_ok» : calibrated «82누311-1» = notLiable := by decide
theorem «84누202-1_ok» : calibrated «84누202-1» = notLiable := by decide
theorem «84누296-1_ok» : calibrated «84누296-1» = notLiable := by decide
theorem «84누570-1_fail» : calibrated «84누570-1» ≠ undetermined := by decide
theorem «84누560-1_ok» : calibrated «84누560-1» = notLiable := by decide
theorem «84누688-1_ok» : calibrated «84누688-1» = liable := by decide
theorem «85누55-1_ok» : calibrated «85누55-1» = notLiable := by decide
theorem «84누674-1_ok» : calibrated «84누674-1» = notLiable := by decide
theorem «85누63-1_ok» : calibrated «85누63-1» = notLiable := by decide
theorem «85누99-1_ok» : calibrated «85누99-1» = notLiable := by decide
theorem «84누609-1_ok» : calibrated «84누609-1» = notLiable := by decide
theorem «85누392-1_ok» : calibrated «85누392-1» = notLiable := by decide
theorem «84누513-1_ok» : calibrated «84누513-1» = notLiable := by decide
theorem «84누722-1_ok» : calibrated «84누722-1» = notLiable := by decide
theorem «85누662-1_ok» : calibrated «85누662-1» = notLiable := by decide
theorem «85누19-1_ok» : calibrated «85누19-1» = notLiable := by decide
theorem «85누405-1_ok» : calibrated «85누405-1» = notLiable := by decide
theorem «85누813-1_ok» : calibrated «85누813-1» = notLiable := by decide
theorem «85누585-1_ok» : calibrated «85누585-1» = notLiable := by decide
theorem «86누6-1_ok» : calibrated «86누6-1» = notLiable := by decide
theorem «86누39-1_ok» : calibrated «86누39-1» = notLiable := by decide
theorem «86누105-1_ok» : calibrated «86누105-1» = notLiable := by decide
theorem «86누146-1_ok» : calibrated «86누146-1» = notLiable := by decide
theorem «86누167-1_ok» : calibrated «86누167-1» = notLiable := by decide
theorem «86누167-2_ok» : calibrated «86누167-2» = notLiable := by decide
theorem «86누167-3_fail» : calibrated «86누167-3» ≠ notLiable := by decide
theorem «86누255-1_ok» : calibrated «86누255-1» = notLiable := by decide
theorem «86누397-1_ok» : calibrated «86누397-1» = notLiable := by decide
theorem «85누893-1_ok» : calibrated «85누893-1» = notLiable := by decide
theorem «86누175-1_ok» : calibrated «86누175-1» = notLiable := by decide
theorem «86누74-1_ok» : calibrated «86누74-1» = notLiable := by decide
theorem «86누300-1_ok» : calibrated «86누300-1» = notLiable := by decide
theorem «86누727-1_ok» : calibrated «86누727-1» = notLiable := by decide
theorem «86누605-1_ok» : calibrated «86누605-1» = notLiable := by decide
theorem «86누747-1_ok» : calibrated «86누747-1» = liable := by decide
theorem «86누747-2_ok» : calibrated «86누747-2» = notLiable := by decide
theorem «86누699-1_ok» : calibrated «86누699-1» = notLiable := by decide
theorem «87누36-2_ok» : calibrated «87누36-2» = notLiable := by decide
theorem «87누215-1_ok» : calibrated «87누215-1» = notLiable := by decide
theorem «87누938-1_ok» : calibrated «87누938-1» = notLiable := by decide
theorem «88누803-1_ok» : calibrated «88누803-1» = notLiable := by decide
theorem «88누1653-1_ok» : calibrated «88누1653-1» = notLiable := by decide
theorem «88누10961-1_ok» : calibrated «88누10961-1» = notLiable := by decide
theorem «88누9268-1_ok» : calibrated «88누9268-1» = liable := by decide
theorem «89누3748-1_ok» : calibrated «89누3748-1» = notLiable := by decide
theorem «89누4956-1_ok» : calibrated «89누4956-1» = notLiable := by decide
theorem «88누9909-1_ok» : calibrated «88누9909-1» = notLiable := by decide
theorem «89누6327-1_ok» : calibrated «89누6327-1» = notLiable := by decide
theorem «89누8118-1_ok» : calibrated «89누8118-1» = notLiable := by decide
theorem «89누1414-1_ok» : calibrated «89누1414-1» = notLiable := by decide
theorem «89누8262-1_fail» : calibrated «89누8262-1» ≠ undetermined := by decide
theorem «90누1892-1_ok» : calibrated «90누1892-1» = liable := by decide
theorem «90누1892-3_fail» : calibrated «90누1892-3» ≠ notLiable := by decide
theorem «90누1083-1_ok» : calibrated «90누1083-1» = liable := by decide
theorem «90누4235-1_ok» : calibrated «90누4235-1» = notLiable := by decide
theorem «89누7979-1_ok» : calibrated «89누7979-1» = notLiable := by decide
theorem «90누7821-1_ok» : calibrated «90누7821-1» = notLiable := by decide
theorem «91누1721-2_ok» : calibrated «91누1721-2» = liable := by decide
theorem «91누8999-1_ok» : calibrated «91누8999-1» = notLiable := by decide
theorem «92누10906-1_ok» : calibrated «92누10906-1» = liable := by decide
theorem «92누10906-2_ok» : calibrated «92누10906-2» = notLiable := by decide
theorem «92누10210-1_ok» : calibrated «92누10210-1» = liable := by decide
theorem «92누10210-3_ok» : calibrated «92누10210-3» = notLiable := by decide
theorem «93누23411-1_fail» : calibrated «93누23411-1» ≠ undetermined := by decide
theorem «93누23411-2_fail» : calibrated «93누23411-2» ≠ undetermined := by decide
theorem «94누7997-1_ok» : calibrated «94누7997-1» = liable := by decide
theorem «94누7997-2_ok» : calibrated «94누7997-2» = liable := by decide
theorem «94누13077-1_ok» : calibrated «94누13077-1» = liable := by decide
theorem «94누14001-1_ok» : calibrated «94누14001-1» = liable := by decide
theorem «95누13203-1_ok» : calibrated «95누13203-1» = liable := by decide
theorem «95누14756-2_ok» : calibrated «95누14756-2» = liable := by decide
theorem «95누14770-1_ok» : calibrated «95누14770-1» = liable := by decide
theorem «95누14770-4_ok» : calibrated «95누14770-4» = liable := by decide
theorem «97누17469-1_ok» : calibrated «97누17469-1» = liable := by decide
theorem «95누15704-1_ok» : calibrated «95누15704-1» = liable := by decide
theorem «97누5930-1_fail» : calibrated «97누5930-1» ≠ undetermined := by decide
theorem «98두12062-1_ok» : calibrated «98두12062-1» = notLiable := by decide
theorem «98두12062-2_ok» : calibrated «98두12062-2» = liable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «78누107-1_literal» : literal «78누107-1» = liable := by decide
theorem «79누81-1_literal» : literal «79누81-1» = notLiable := by decide
theorem «79누181-1_literal» : literal «79누181-1» = notLiable := by decide
theorem «79누181-3_literal» : literal «79누181-3» = liable := by decide
theorem «80누150-1_literal» : literal «80누150-1» = liable := by decide
theorem «80누150-3_literal_fails» : literal «80누150-3» ≠ notLiable := by decide
theorem «79누447-1_literal» : literal «79누447-1» = liable := by decide
theorem «80누403-1_literal_fails» : literal «80누403-1» ≠ notLiable := by decide
theorem «80누500-1_literal» : literal «80누500-1» = notLiable := by decide
theorem «80누223-2_literal» : literal «80누223-2» = notLiable := by decide
theorem «82누129-1_literal_fails» : literal «82누129-1» ≠ notLiable := by decide
theorem «82누291-1_literal» : literal «82누291-1» = notLiable := by decide
theorem «82누8-1_literal» : literal «82누8-1» = notLiable := by decide
theorem «82누192-1_literal» : literal «82누192-1» = liable := by decide
theorem «82누192-2_literal_fails» : literal «82누192-2» ≠ notLiable := by decide
theorem «82누136-1_literal» : literal «82누136-1» = liable := by decide
theorem «82누292-1_literal» : literal «82누292-1» = notLiable := by decide
theorem «82누359-1_literal» : literal «82누359-1» = notLiable := by decide
theorem «82누553-1_literal» : literal «82누553-1» = notLiable := by decide
theorem «82누123-2_literal» : literal «82누123-2» = notLiable := by decide
theorem «83누272-1_literal» : literal «83누272-1» = notLiable := by decide
theorem «83누503-1_literal» : literal «83누503-1» = notLiable := by decide
theorem «81누134-1_literal» : literal «81누134-1» = notLiable := by decide
theorem «83누607-1_literal» : literal «83누607-1» = notLiable := by decide
theorem «82누311-1_literal» : literal «82누311-1» = notLiable := by decide
theorem «84누202-1_literal» : literal «84누202-1» = notLiable := by decide
theorem «84누296-1_literal» : literal «84누296-1» = notLiable := by decide
theorem «84누570-1_literal_fails» : literal «84누570-1» ≠ undetermined := by decide
theorem «84누560-1_literal» : literal «84누560-1» = notLiable := by decide
theorem «84누688-1_literal» : literal «84누688-1» = liable := by decide
theorem «85누55-1_literal» : literal «85누55-1» = notLiable := by decide
theorem «84누674-1_literal» : literal «84누674-1» = notLiable := by decide
theorem «85누63-1_literal» : literal «85누63-1» = notLiable := by decide
theorem «85누99-1_literal_fails» : literal «85누99-1» ≠ notLiable := by decide
theorem «84누609-1_literal» : literal «84누609-1» = notLiable := by decide
theorem «85누392-1_literal» : literal «85누392-1» = notLiable := by decide
theorem «84누513-1_literal» : literal «84누513-1» = notLiable := by decide
theorem «84누722-1_literal» : literal «84누722-1» = notLiable := by decide
theorem «85누662-1_literal» : literal «85누662-1» = notLiable := by decide
theorem «85누19-1_literal_fails» : literal «85누19-1» ≠ notLiable := by decide
theorem «85누405-1_literal» : literal «85누405-1» = notLiable := by decide
theorem «85누813-1_literal» : literal «85누813-1» = notLiable := by decide
theorem «85누585-1_literal» : literal «85누585-1» = notLiable := by decide
theorem «86누6-1_literal_fails» : literal «86누6-1» ≠ notLiable := by decide
theorem «86누39-1_literal» : literal «86누39-1» = notLiable := by decide
theorem «86누105-1_literal_fails» : literal «86누105-1» ≠ notLiable := by decide
theorem «86누146-1_literal» : literal «86누146-1» = notLiable := by decide
theorem «86누167-1_literal_fails» : literal «86누167-1» ≠ notLiable := by decide
theorem «86누167-2_literal» : literal «86누167-2» = notLiable := by decide
theorem «86누167-3_literal_fails» : literal «86누167-3» ≠ notLiable := by decide
theorem «86누255-1_literal» : literal «86누255-1» = notLiable := by decide
theorem «86누397-1_literal» : literal «86누397-1» = notLiable := by decide
theorem «85누893-1_literal» : literal «85누893-1» = notLiable := by decide
theorem «86누175-1_literal_fails» : literal «86누175-1» ≠ notLiable := by decide
theorem «86누74-1_literal_fails» : literal «86누74-1» ≠ notLiable := by decide
theorem «86누300-1_literal_fails» : literal «86누300-1» ≠ notLiable := by decide
theorem «86누727-1_literal_fails» : literal «86누727-1» ≠ notLiable := by decide
theorem «86누605-1_literal» : literal «86누605-1» = notLiable := by decide
theorem «86누747-1_literal» : literal «86누747-1» = liable := by decide
theorem «86누747-2_literal_fails» : literal «86누747-2» ≠ notLiable := by decide
theorem «86누699-1_literal_fails» : literal «86누699-1» ≠ notLiable := by decide
theorem «87누36-2_literal» : literal «87누36-2» = notLiable := by decide
theorem «87누215-1_literal» : literal «87누215-1» = notLiable := by decide
theorem «87누938-1_literal_fails» : literal «87누938-1» ≠ notLiable := by decide
theorem «88누803-1_literal» : literal «88누803-1» = notLiable := by decide
theorem «88누1653-1_literal» : literal «88누1653-1» = notLiable := by decide
theorem «88누10961-1_literal_fails» : literal «88누10961-1» ≠ notLiable := by decide
theorem «88누9268-1_literal» : literal «88누9268-1» = liable := by decide
theorem «89누3748-1_literal» : literal «89누3748-1» = notLiable := by decide
theorem «89누4956-1_literal_fails» : literal «89누4956-1» ≠ notLiable := by decide
theorem «88누9909-1_literal_fails» : literal «88누9909-1» ≠ notLiable := by decide
theorem «89누6327-1_literal» : literal «89누6327-1» = notLiable := by decide
theorem «89누8118-1_literal_fails» : literal «89누8118-1» ≠ notLiable := by decide
theorem «89누1414-1_literal_fails» : literal «89누1414-1» ≠ notLiable := by decide
theorem «89누8262-1_literal_fails» : literal «89누8262-1» ≠ undetermined := by decide
theorem «90누1892-1_literal» : literal «90누1892-1» = liable := by decide
theorem «90누1892-3_literal_fails» : literal «90누1892-3» ≠ notLiable := by decide
theorem «90누1083-1_literal» : literal «90누1083-1» = liable := by decide
theorem «90누4235-1_literal» : literal «90누4235-1» = notLiable := by decide
theorem «89누7979-1_literal» : literal «89누7979-1» = notLiable := by decide
theorem «90누7821-1_literal_fails» : literal «90누7821-1» ≠ notLiable := by decide
theorem «91누1721-2_literal» : literal «91누1721-2» = liable := by decide
theorem «91누8999-1_literal» : literal «91누8999-1» = notLiable := by decide
theorem «92누10906-1_literal» : literal «92누10906-1» = liable := by decide
theorem «92누10906-2_literal_fails» : literal «92누10906-2» ≠ notLiable := by decide
theorem «92누10210-1_literal» : literal «92누10210-1» = liable := by decide
theorem «92누10210-3_literal» : literal «92누10210-3» = notLiable := by decide
theorem «93누23411-1_literal_fails» : literal «93누23411-1» ≠ undetermined := by decide
theorem «93누23411-2_literal_fails» : literal «93누23411-2» ≠ undetermined := by decide
theorem «94누7997-1_literal» : literal «94누7997-1» = liable := by decide
theorem «94누7997-2_literal» : literal «94누7997-2» = liable := by decide
theorem «94누13077-1_literal» : literal «94누13077-1» = liable := by decide
theorem «94누14001-1_literal» : literal «94누14001-1» = liable := by decide
theorem «95누13203-1_literal» : literal «95누13203-1» = liable := by decide
theorem «95누14756-2_literal» : literal «95누14756-2» = liable := by decide
theorem «95누14770-1_literal» : literal «95누14770-1» = liable := by decide
theorem «95누14770-4_literal» : literal «95누14770-4» = liable := by decide
theorem «97누17469-1_literal» : literal «97누17469-1» = liable := by decide
theorem «95누15704-1_literal» : literal «95누15704-1» = liable := by decide
theorem «97누5930-1_literal_fails» : literal «97누5930-1» ≠ undetermined := by decide
theorem «98두12062-1_literal» : literal «98두12062-1» = notLiable := by decide
theorem «98두12062-2_literal» : literal «98두12062-2» = liable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("78누107-1", «78누107-1», liable),
  ("79누81-1", «79누81-1», notLiable),
  ("79누181-1", «79누181-1», notLiable),
  ("79누181-3", «79누181-3», liable),
  ("80누150-1", «80누150-1», liable),
  ("80누150-3", «80누150-3», notLiable),
  ("79누447-1", «79누447-1», liable),
  ("80누403-1", «80누403-1», notLiable),
  ("80누500-1", «80누500-1», notLiable),
  ("80누223-2", «80누223-2», notLiable),
  ("82누129-1", «82누129-1», notLiable),
  ("82누291-1", «82누291-1», notLiable),
  ("82누8-1", «82누8-1», notLiable),
  ("82누192-1", «82누192-1», liable),
  ("82누192-2", «82누192-2», notLiable),
  ("82누136-1", «82누136-1», liable),
  ("82누292-1", «82누292-1», notLiable),
  ("82누359-1", «82누359-1», notLiable),
  ("82누553-1", «82누553-1», notLiable),
  ("82누123-2", «82누123-2», notLiable),
  ("83누272-1", «83누272-1», notLiable),
  ("83누503-1", «83누503-1», notLiable),
  ("81누134-1", «81누134-1», notLiable),
  ("83누607-1", «83누607-1», notLiable),
  ("82누311-1", «82누311-1», notLiable),
  ("84누202-1", «84누202-1», notLiable),
  ("84누296-1", «84누296-1», notLiable),
  ("84누570-1", «84누570-1», undetermined),
  ("84누560-1", «84누560-1», notLiable),
  ("84누688-1", «84누688-1», liable),
  ("85누55-1", «85누55-1», notLiable),
  ("84누674-1", «84누674-1», notLiable),
  ("85누63-1", «85누63-1», notLiable),
  ("85누99-1", «85누99-1», notLiable),
  ("84누609-1", «84누609-1», notLiable),
  ("85누392-1", «85누392-1», notLiable),
  ("84누513-1", «84누513-1», notLiable),
  ("84누722-1", «84누722-1», notLiable),
  ("85누662-1", «85누662-1», notLiable),
  ("85누19-1", «85누19-1», notLiable),
  ("85누405-1", «85누405-1», notLiable),
  ("85누813-1", «85누813-1», notLiable),
  ("85누585-1", «85누585-1», notLiable),
  ("86누6-1", «86누6-1», notLiable),
  ("86누39-1", «86누39-1», notLiable),
  ("86누105-1", «86누105-1», notLiable),
  ("86누146-1", «86누146-1», notLiable),
  ("86누167-1", «86누167-1», notLiable),
  ("86누167-2", «86누167-2», notLiable),
  ("86누167-3", «86누167-3», notLiable),
  ("86누255-1", «86누255-1», notLiable),
  ("86누397-1", «86누397-1», notLiable),
  ("85누893-1", «85누893-1», notLiable),
  ("86누175-1", «86누175-1», notLiable),
  ("86누74-1", «86누74-1», notLiable),
  ("86누300-1", «86누300-1», notLiable),
  ("86누727-1", «86누727-1», notLiable),
  ("86누605-1", «86누605-1», notLiable),
  ("86누747-1", «86누747-1», liable),
  ("86누747-2", «86누747-2», notLiable),
  ("86누699-1", «86누699-1», notLiable),
  ("87누36-2", «87누36-2», notLiable),
  ("87누215-1", «87누215-1», notLiable),
  ("87누938-1", «87누938-1», notLiable),
  ("88누803-1", «88누803-1», notLiable),
  ("88누1653-1", «88누1653-1», notLiable),
  ("88누10961-1", «88누10961-1», notLiable),
  ("88누9268-1", «88누9268-1», liable),
  ("89누3748-1", «89누3748-1», notLiable),
  ("89누4956-1", «89누4956-1», notLiable),
  ("88누9909-1", «88누9909-1», notLiable),
  ("89누6327-1", «89누6327-1», notLiable),
  ("89누8118-1", «89누8118-1», notLiable),
  ("89누1414-1", «89누1414-1», notLiable),
  ("89누8262-1", «89누8262-1», undetermined),
  ("90누1892-1", «90누1892-1», liable),
  ("90누1892-3", «90누1892-3», notLiable),
  ("90누1083-1", «90누1083-1», liable),
  ("90누4235-1", «90누4235-1», notLiable),
  ("89누7979-1", «89누7979-1», notLiable),
  ("90누7821-1", «90누7821-1», notLiable),
  ("91누1721-2", «91누1721-2», liable),
  ("91누8999-1", «91누8999-1», notLiable),
  ("92누10906-1", «92누10906-1», liable),
  ("92누10906-2", «92누10906-2», notLiable),
  ("92누10210-1", «92누10210-1», liable),
  ("92누10210-3", «92누10210-3», notLiable),
  ("93누23411-1", «93누23411-1», undetermined),
  ("93누23411-2", «93누23411-2», undetermined),
  ("94누7997-1", «94누7997-1», liable),
  ("94누7997-2", «94누7997-2», liable),
  ("94누13077-1", «94누13077-1», liable),
  ("94누14001-1", «94누14001-1», liable),
  ("95누13203-1", «95누13203-1», liable),
  ("95누14756-2", «95누14756-2», liable),
  ("95누14770-1", «95누14770-1», liable),
  ("95누14770-4", «95누14770-4», liable),
  ("97누17469-1", «97누17469-1», liable),
  ("95누15704-1", «95누15704-1», liable),
  ("97누5930-1", «97누5930-1», undetermined),
  ("98두12062-1", «98두12062-1», notLiable),
  ("98두12062-2", «98두12062-2», liable)
]

end VJK.NTS.SecondaryLiability.Holdout
