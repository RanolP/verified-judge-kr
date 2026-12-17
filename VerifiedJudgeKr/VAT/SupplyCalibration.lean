import VerifiedJudgeKr.VAT.Supply

/-!
# 재화의 공급 보정용 판례 (2000~2014년 선고)

`scripts/vat6/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Supply.Calibration

open Verdict

/-- 98두16644-3 (선고 20010223). 원고는 영리 목적으로 사업상 독립적으로 항공화물운송주선업을 영위하면서 사업에 필요한 창고시설물이용권을 보유하다 양도하였으므로 1회적 양도라도 주된 사업과 관련한 재화의 공급이다. 1회적 처분에 불과하다며 과세처분을 위법하다고 본 원심을 파기환송하였다. -/
def «98두16644-3» : Facts := { date := 20010223, cause := some .sale, business := some true, consideration := some true }

/-- 99두9247-1 (선고 20010313). 재화의 공급에서 인도 또는 양도는 궁극적으로 재화를 사용·소비할 권한의 이전이 수반되어야 하므로 임가공 목적 원자재 수출·제공만으로는 재화의 공급이 아니다. 원심 판단을 지지하였다. -/
def «99두9247-1» : Facts := { date := 20010313, cause := some .other, business := some true }

/-- 2000두7520-3 (선고 20011026). 원심은 물적시설·기술 일체 인수, 근로자 75.6% 채용 등을 들어 사업양도라고 보았다. 대법원은 근로관계 비승계, 신규채용 형식과 인적조직 재구성, 채권·채무와 거래선·상호 미인수, 생산전략 변경 등에 비추어 인적·물적 조직을 동일성을 유지하며 포괄 이전받았다고 보기 부족하다며 원심을 파기환송하였다. 따라서 사업양도가 아닌 재화의 공급으로서 매입세액 공제 -/
def «2000두7520-3» : Facts := { date := 19970217, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false, transfereeTaxable := some true }

/-- 2002두8800-1 (선고 20030110). 양수인 의료재단은 건물을 병원 진료실·병실로 사용하고, 지하층 임대차만 일시 승계했다가 기간 만료 전 명도받은 후 전혀 임대하지 않았으며 의료법인은 영리 부동산임대업을 할 수 없다. 원심(제1심 인용)은 사업의 동일성을 유지한 포괄적 양도가 아니라고 보아 재화의 공급으로 과세한 처분을 적법하다고 하였고 대법원은 이를 지지하였다. -/
def «2002두8800-1» : Facts := { date := 19990727, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 2001두6586-2 (선고 20030425). 자기를 위하여 직접 사용·소비한다는 것은 재화의 형태를 유지하면서 쓰거나 형태를 없애면서 쓰는 것을 말하므로, 할인 판매만으로 할인액 상당 재화가치를 면세사업을 위해 직접 사용·소비하였다고 할 수 없다는 원심을 지지하였다. -/
def «2001두6586-2» : Facts := { date := 20030425, cause := some .selfSupply, business := some true }

/-- 2002두9292-1 (선고 20031212). 정품 무상 제공은 판매촉진을 위한 판매부대비용이고 그 실질적 공급대가는 유상으로 판매하는 동종 상품의 대가에 포함되어 있으므로 사업상 증여에 해당하지 않는다는 원심을 지지하였다. 형식상 무상이나 실질 대가가 유상 판매가에 포함된 것으로 보아 별도 과세를 부정한 것이다. -/
def «2002두9292-1» : Facts := { date := 20031212, cause := some .selfSupply, business := some true }

/-- 2004두10593-1 (선고 20041210). 원고들은 모텔 부동산과 집기·비품 등 일체의 시설을 양도하였으나 양수인이 간이과세자로 등록하였다. 대법원은 과세유형을 달리하는 간이과세자에 대한 양도는 사업의 동일성을 유지한 포괄적 양도가 아니어서 시행령 제17조 제2항 괄호에 의해 사업양도에서 제외되고, 과세기간 종료일 기준으로 양수인이 간이과세자이면 적용된다고 하여 재화의 공급으로 본 원심을 지지하였다 -/
def «2004두10593-1» : Facts := { date := 20020510, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true, transfereeTaxable := some true }

/-- 2004두5485-1 (선고 20050728). 채무변제와 관련한 재산권 양도는 특별한 사정이 없는 한 담보 또는 변제 방법으로 추정되고 제3자가 양도한 경우도 같다. 원고들은 담보 목적으로 입회금납입영수증을 받았고 담보권자로서 환가를 의뢰하였으며 회원명부상 매원개발이 매수인에게 직접 양도한 것으로 되어 있으므로 원고들의 재화 공급이 아니라는 원심 결론을 지지하였다. 다만 사업 무관 재화라는 원심의 부가 -/
def «2004두5485-1» : Facts := { date := 20050728, cause := some .security }

/-- 2005두10453-1 (선고 20060113). 시행령 제21조 제1항 단서의 '폐업 전에 공급한'은 공급의 상대방·시기·가액을 확정할 수 있는 계약 등 법률상 원인이 폐업 전에 발생한 경우를 포함하므로, 2000. 2. 29. 계약 체결 후 2000. 3. 31. 폐업하고 이후 잔금 수령·인도한 시설 양도는 폐업 전 공급으로서 폐업일이 공급시기이다. 폐업 후 비사업자 지위의 양도로서 폐업시 잔존재화 의 -/
def «2005두10453-1» : Facts := { date := 20000229, cause := some .sale, business := some true, consideration := some true }

/-- 2004두8422-1 (선고 20060428). 원심은 임대인 지위·근저당채무 승계 등을 들어 사업양도로 보았다. 대법원은 매도인의 미지급 공사비·후순위채권 처리 특약, 일부 임대차 조건 변경, 관리직원 미승계, 자산·부채·영업권 평가 및 대고객관계 등 이전 흔적이 없는 점, 부가가치세를 실제 거래징수·신고한 점 등에 비추어 건물만을 특정하여 양도한 것이라고 보아 원심을 파기환송하였다. 따라서 사업양도가 -/
def «2004두8422-1» : Facts := { date := 20060428, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false, transfereeTaxable := some true }

/-- 2005두2926-1 (선고 20061013). 토지신탁 수탁회사가 미분양 호실을 시공회사에 분양하고 대금 일부 미지급·이전등기 미경료 상태에서 간이인도로 점유를 이전한 것은 수탁회사의 시공회사에 대한 재화의 공급이고, 시공회사가 실수요자와 체결한 분양계약상 지위 승계계약은 실질상 시공회사의 실수요자에 대한 매도로서 시공회사의 재화 공급이라고 보았다. 따라서 공급자를 원고(위탁자)로 기재한 세금계산서는  -/
def «2005두2926-1» : Facts := { date := 20061013, cause := some .sale, business := some true, consideration := some true }

/-- 2005두10002-1 (선고 20070712). 원고가 단일 사업장인 예식장건물을 매도하면서 임대인 지위를 인계하고 양수인이 같은 장소에서 부동산임대업 사업자등록을 하여 임대업을 영위한 사안에서, 원심이 인정한 사업양도를 전제로 매매가 부가가치세 과세대상이 아니라고 보았다. 이에 따라 건물 양도분 가산세 부과는 위법하다는 원심 결론을 유지하였다. -/
def «2005두10002-1» : Facts := { date := 20020515, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true, transfereeTaxable := some true }

/-- 2005두17294-1 (선고 20071129). 원심은 매도인이 모든 권리의무를 포괄 양도하고 원고가 부동산 임대업을 이어받았으므로 사업양도라고 보았으나, 대법원은 건물이 면세 의료업의 물적 시설로도 제공되었고 양도 후 매도인이 이를 임차해 의료업을 계속한 점, 건물 전체 대금에 대한 세금계산서 교부 및 부가가치세 지급, 종업원 사직서 징구 특약, 자산·부채·영업권 평가가 없는 점 등에 비추어 사업 전체 -/
def «2005두17294-1» : Facts := { date := 20071129, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false, transfereeTaxable := some true }

/-- 2006두446-1 (선고 20080229). 소외 회사가 아스콘 공장 부지·건물·기계시설·영업권·KS인증권 등 사업시설 일체를 원고에게 양도한 것은 포괄적 양도로서 사업양도에 해당하고, 종전 종업원 임금·퇴직금을 원고가 책임지지 않기로 했더라도 장애가 되지 않는다는 원심을 지지하였다. -/
def «2006두446-1» : Facts := { date := 20080229, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 2006두446-2 (선고 20080229). 양수인인 원고가 세금계산서를 교부받고 부가가치세를 거래징수당했더라도 양도인이 그 세액을 신고·납부하지 않은 이상 구법 제6조 제6항 제2호 단서 및 시행령 제17조 제3항의 예외적 재화의 공급에 해당하지 않아 매입세액 공제를 받을 수 없다는 원심을 지지하였다. -/
def «2006두446-2» : Facts := { date := 20080229, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 2006두14773-1 (선고 20080612). 부동산임대업을 영위하던 원고가 임대업에 제공되던 부동산을 양도한 것은 재화의 공급이므로 그 목적이 사업폐지를 위한 것이라도 부가가치세 과세대상이라는 원심을 지지하였다. -/
def «2006두14773-1» : Facts := { date := 20080612, cause := some .sale, business := some true, consideration := some true }

/-- 2006두2459-1 (선고 20080724). 부동산임대업자인 원고가 임대사업에 제공되던 건물을 매도한 후 폐업한 것은 사업자로서 계약상 원인에 의하여 사업관련 재화를 양도한 것으로서 영리목적이나 계속·반복성과 무관하게 재화의 공급이다. 원심이 자본재 양도는 사업상 목적의 양도가 아니라는 주장에 판단하지 않은 잘못은 결과에 영향이 없다고 하였다. -/
def «2006두2459-1» : Facts := { date := 20001030, cause := some .sale, business := some true, consideration := some true }

/-- 2008두9737-1 (선고 20081211). 원고가 공급자들로부터 금지금을 매입하여 당일 인도받고 대금을 모두 지급한 뒤 수출한 사안에서, 전체 거래가 단기간에 이루어지고 중간에 폭탄업체가 있다는 사정만으로는 이 사건 거래를 명목상 거래로 단정할 수 없다고 하였다. 명목상 거래로 보아 사실과 다른 세금계산서라고 판단한 원심을 법리오해·심리미진으로 파기환송하였다(대법원 판단 방향은 재화의 공급). -/
def «2008두9737-1» : Facts := { date := 20081211, cause := some .sale, business := some true, consideration := some true }

/-- 2006두13497-1 (선고 20081224). 구입가 약 21만 원인 물수건제조기를 10배인 220만 원에 판매한 것으로 처리하였고, 투자자들은 원금 초과 회수나 수당이 목적이었을 뿐 사용·소비 의도가 없었으며 실제 인도도 없었고 원고도 해당 수량을 확보하지 않았으므로, 매매 형식은 외관에 불과하고 실질은 투자금 유치로서 재화의 공급이 아니라는 원심을 지지하였다. -/
def «2006두13497-1» : Facts := { date := 20081224, cause := some .sale, business := some true }

/-- 2006두17895-1 (선고 20081224). 원심은 인적 요소 미양수, 일부 수분양자 해지·중도금 반환, 분양대행 미승계, 독립 사업장 부존재 등을 들어 사업양도가 아니라고 보았으나, 대법원은 원고가 사업시행권·대출금채무·분양계약 및 용역계약상 권리의무·인허가권·진행 중 공사 등 일체를 포괄 양수하여 사업을 계속하였고, 인적 설비는 이 사업의 핵심 요소가 아니며 중도금 반환은 오히려 승계를 나타내는  -/
def «2006두17895-1» : Facts := { date := 20040329, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 2006두8372-3 (선고 20081224). 분양형 토지신탁에서 건물 신축 도중 신탁이 종료되면 특약이 없는 한 신축 중 건물은 신탁법 제60조에 따라 위탁자에게 귀속되므로, 이 사건 건물은 원고의 폐업시 잔존재화에 해당한다는 원심 결론을 지지하였다(귀속 근거에 관한 원심 이유는 잘못이라고 지적). 매입세액 공제 여부는 판단되지 않았다. -/
def «2006두8372-3» : Facts := { date := 20010630, cause := some .closureRemaining, business := some true }

/-- 2008두13446-1 (선고 20090623). 원고가 9개 공급자로부터 금지금을 매입하여 당일 인도받고 대금을 지급한 뒤 당일 홍콩에 수출한 사안에서, 전체거래가 대부분 하루에 이루어지고 폭탄업체가 개재되었다는 사정만으로 명목상 거래로 단정할 수 없다고 하였다. 사실과 다른 세금계산서로 본 원심의 부가가치세 부분을 파기환송하였다(대법원 판단 방향은 재화의 공급). -/
def «2008두13446-1» : Facts := { date := 20090623, cause := some .sale, business := some true, consideration := some true }

/-- 2009두22256-1 (선고 20100429). 당사자들이 토지·건물·유형자산 일체를 매매 부동산으로 특정하였고, 계약 당시 철거에 관한 종국적 합의가 없었으며(호텔 계속운영 대비 조항), 본관 철골을 남긴 증축이 이루어졌고, 원고가 건물에 대해서도 이전등기·세금계산서 발행·인도를 하였고 매수인이 철거신고 의무를 부담한 점 등에 비추어 매매대금에 건물 공급대가가 포함되어 있다고 본 원심을 지지하였다. 후 -/
def «2009두22256-1» : Facts := { date := 20100429, cause := some .sale, business := some true, consideration := some true }

/-- 2011두30281-1 (선고 20120413). 게임머니는 재산적 가치가 있는 무체물로서 재화에 해당하고, 원고의 게임머니 매도거래는 재화의 공급이며, 원고는 부가가치를 창출할 수 있는 정도의 사업형태를 갖추고 계속·반복적 의사로 공급하였으므로 사업자에 해당한다는 원심을 지지하였다. -/
def «2011두30281-1» : Facts := { date := 20120413, cause := some .sale, business := some true, consideration := some true }

/-- 2010두23170-1 (선고 20120509). 판매목적 타사업장 반출도 본래 법 제6조 제1항의 재화의 공급이 아니고 시행령 제15조 제2항이 사업장 과세원칙에 따라 공급으로 의제할 뿐이므로, 원료·자재로 사용하기 위한 반출이 공급으로 의제되지 않는다고 하여 그 재화가 비과세사업에 사용된 것이라고 할 수 없다. 반출이 공급이 아니라는 이유로 수원지점이 과세·비과세 겸영사업장이라고 본 원심을 파기환송하였 -/
def «2010두23170-1» : Facts := { date := 20120509, cause := some .selfSupply, business := some true, consideration := some false }

/-- 2010두29192-1 (선고 20130228). 원고가 1991년부터 2002년까지 6회에 걸쳐 토지 매수·상가 신축·3개월~1년 6개월 임대 후 양도를 반복하였으므로 제1부동산(2001. 3. 15. 양도)과 제2부동산(2002. 5. 24. 양도) 중 상가건물의 양도는 부동산매매업의 일환으로서 부가가치세 과세대상이라는 원심을 지지하였다(양도일이 둘이어서 event_date는 null). -/
def «2010두29192-1» : Facts := { date := 20130228, cause := some .sale, business := some true, consideration := some true }

/-- 2010두29192-2 (선고 20130228). 제1, 2부동산의 양도가 부동산매매업자로서의 사업활동의 일환으로 이루어진 이상 임대업 사업자등록 후 일시 임대하였더라도 사업의 양도에 해당하지 않는다는 원심을 지지하였다. -/
def «2010두29192-2» : Facts := { date := 20130228, cause := some .businessTransfer, business := some true, consideration := some true }

/-- 2011두3623-1 (선고 20131024). 계약상·법률상 원인에 의한 재화 공급으로 제6조 제1항의 과세대상이 된 재화에는 제4항 공급의제가 적용될 여지가 없는데, 건물 기부채납을 재화의 공급으로 보더라도 폐업일(2006. 3. 31.) 전인 2006. 3. 28. 채납 의사표시로 공급시기가 도래하였고, 협약 내용과 신축·기부 경위상 이는 재화가 아닌 용역의 공급이므로 잔존재화 공급의제를 적용할 수 -/
def «2011두3623-1» : Facts := { date := 20060331, cause := some .closureRemaining, business := some true, inputDeducted := some true }

/-- 2011두3623-2 (선고 20131024). 재화는 재산적 가치가 있는 유체물·무체물인데, 건설 중인 자산의 대부분(용역비·기초토목공사비)과 아스팔트·화단 등 구축물은 토지와 분리되면 재산적 가치를 상실하므로 잔존재화 공급의제 대상이 아니라는 원심을 지지하였다. 면세 및 시가 산정에 관한 원심의 부가적 판단은 결과에 영향이 없다고 하였다. -/
def «2011두3623-2» : Facts := { date := 20060331, cause := some .closureRemaining, business := some true, inputDeducted := some true }

theorem «98두16644-3_ok» : calibrated «98두16644-3» = supply := by decide
theorem «99두9247-1_fail» : calibrated «99두9247-1» ≠ notSupply := by decide
theorem «2000두7520-3_ok» : calibrated «2000두7520-3» = supply := by decide
theorem «2002두8800-1_ok» : calibrated «2002두8800-1» = supply := by decide
theorem «2001두6586-2_ok» : calibrated «2001두6586-2» = notSupply := by decide
theorem «2002두9292-1_ok» : calibrated «2002두9292-1» = notSupply := by decide
theorem «2004두10593-1_fail» : calibrated «2004두10593-1» ≠ supply := by decide
theorem «2004두5485-1_ok» : calibrated «2004두5485-1» = notSupply := by decide
theorem «2005두10453-1_ok» : calibrated «2005두10453-1» = supply := by decide
theorem «2004두8422-1_ok» : calibrated «2004두8422-1» = supply := by decide
theorem «2005두2926-1_ok» : calibrated «2005두2926-1» = supply := by decide
theorem «2005두10002-1_ok» : calibrated «2005두10002-1» = notSupply := by decide
theorem «2005두17294-1_ok» : calibrated «2005두17294-1» = supply := by decide
theorem «2006두446-1_ok» : calibrated «2006두446-1» = notSupply := by decide
theorem «2006두446-2_ok» : calibrated «2006두446-2» = notSupply := by decide
theorem «2006두14773-1_ok» : calibrated «2006두14773-1» = supply := by decide
theorem «2006두2459-1_ok» : calibrated «2006두2459-1» = supply := by decide
theorem «2008두9737-1_ok» : calibrated «2008두9737-1» = supply := by decide
theorem «2006두13497-1_fail» : calibrated «2006두13497-1» ≠ notSupply := by decide
theorem «2006두17895-1_ok» : calibrated «2006두17895-1» = notSupply := by decide
theorem «2006두8372-3_ok» : calibrated «2006두8372-3» = supply := by decide
theorem «2008두13446-1_ok» : calibrated «2008두13446-1» = supply := by decide
theorem «2009두22256-1_ok» : calibrated «2009두22256-1» = supply := by decide
theorem «2011두30281-1_ok» : calibrated «2011두30281-1» = supply := by decide
theorem «2010두23170-1_ok» : calibrated «2010두23170-1» = notSupply := by decide
theorem «2010두29192-1_ok» : calibrated «2010두29192-1» = supply := by decide
theorem «2010두29192-2_ok» : calibrated «2010두29192-2» = supply := by decide
theorem «2011두3623-1_fail» : calibrated «2011두3623-1» ≠ notSupply := by decide
theorem «2011두3623-2_fail» : calibrated «2011두3623-2» ≠ notSupply := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두16644-3_literal» : literal «98두16644-3» = supply := by decide
theorem «99두9247-1_literal_fails» : literal «99두9247-1» ≠ notSupply := by decide
theorem «2000두7520-3_literal» : literal «2000두7520-3» = supply := by decide
theorem «2002두8800-1_literal» : literal «2002두8800-1» = supply := by decide
theorem «2001두6586-2_literal_fails» : literal «2001두6586-2» ≠ notSupply := by decide
theorem «2002두9292-1_literal_fails» : literal «2002두9292-1» ≠ notSupply := by decide
theorem «2004두10593-1_literal_fails» : literal «2004두10593-1» ≠ supply := by decide
theorem «2004두5485-1_literal» : literal «2004두5485-1» = notSupply := by decide
theorem «2005두10453-1_literal» : literal «2005두10453-1» = supply := by decide
theorem «2004두8422-1_literal» : literal «2004두8422-1» = supply := by decide
theorem «2005두2926-1_literal» : literal «2005두2926-1» = supply := by decide
theorem «2005두10002-1_literal» : literal «2005두10002-1» = notSupply := by decide
theorem «2005두17294-1_literal» : literal «2005두17294-1» = supply := by decide
theorem «2006두446-1_literal» : literal «2006두446-1» = notSupply := by decide
theorem «2006두446-2_literal» : literal «2006두446-2» = notSupply := by decide
theorem «2006두14773-1_literal» : literal «2006두14773-1» = supply := by decide
theorem «2006두2459-1_literal» : literal «2006두2459-1» = supply := by decide
theorem «2008두9737-1_literal» : literal «2008두9737-1» = supply := by decide
theorem «2006두13497-1_literal_fails» : literal «2006두13497-1» ≠ notSupply := by decide
theorem «2006두17895-1_literal» : literal «2006두17895-1» = notSupply := by decide
theorem «2006두8372-3_literal» : literal «2006두8372-3» = supply := by decide
theorem «2008두13446-1_literal» : literal «2008두13446-1» = supply := by decide
theorem «2009두22256-1_literal» : literal «2009두22256-1» = supply := by decide
theorem «2011두30281-1_literal» : literal «2011두30281-1» = supply := by decide
theorem «2010두23170-1_literal_fails» : literal «2010두23170-1» ≠ notSupply := by decide
theorem «2010두29192-1_literal» : literal «2010두29192-1» = supply := by decide
theorem «2010두29192-2_literal_fails» : literal «2010두29192-2» ≠ supply := by decide
theorem «2011두3623-1_literal_fails» : literal «2011두3623-1» ≠ notSupply := by decide
theorem «2011두3623-2_literal_fails» : literal «2011두3623-2» ≠ notSupply := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두16644-3", «98두16644-3», supply),
  ("99두9247-1", «99두9247-1», notSupply),
  ("2000두7520-3", «2000두7520-3», supply),
  ("2002두8800-1", «2002두8800-1», supply),
  ("2001두6586-2", «2001두6586-2», notSupply),
  ("2002두9292-1", «2002두9292-1», notSupply),
  ("2004두10593-1", «2004두10593-1», supply),
  ("2004두5485-1", «2004두5485-1», notSupply),
  ("2005두10453-1", «2005두10453-1», supply),
  ("2004두8422-1", «2004두8422-1», supply),
  ("2005두2926-1", «2005두2926-1», supply),
  ("2005두10002-1", «2005두10002-1», notSupply),
  ("2005두17294-1", «2005두17294-1», supply),
  ("2006두446-1", «2006두446-1», notSupply),
  ("2006두446-2", «2006두446-2», notSupply),
  ("2006두14773-1", «2006두14773-1», supply),
  ("2006두2459-1", «2006두2459-1», supply),
  ("2008두9737-1", «2008두9737-1», supply),
  ("2006두13497-1", «2006두13497-1», notSupply),
  ("2006두17895-1", «2006두17895-1», notSupply),
  ("2006두8372-3", «2006두8372-3», supply),
  ("2008두13446-1", «2008두13446-1», supply),
  ("2009두22256-1", «2009두22256-1», supply),
  ("2011두30281-1", «2011두30281-1», supply),
  ("2010두23170-1", «2010두23170-1», notSupply),
  ("2010두29192-1", «2010두29192-1», supply),
  ("2010두29192-2", «2010두29192-2», supply),
  ("2011두3623-1", «2011두3623-1», notSupply),
  ("2011두3623-2", «2011두3623-2», notSupply)
]

end VJK.VAT.Supply.Calibration
