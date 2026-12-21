# 판례 구조화 추출 지침 (부가가치세 과세표준·공급가액: 부가가치세법 제29조, 구 부가가치세법 제13조)

목적: 대법원 판결을 읽고 '과세관청이 쟁점 금액을 공급가액(과세표준)에 넣거나 뺀 판단, 또는 시가·안분으로 공급가액을 산정한 방식이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측으로 채우지 않는다.
공급가액 산정과 무관한 쟁점(공급 해당 여부, 공급시기, 납세의무자, 면세·영세율, 매입세액, 세금계산서, 가산세의 정당한 사유, 신의칙, 제척기간, 절차, 법인세·소득세·관세 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 일부파기 | 기타",
  "law_version": {
    "law_explicit": "'구 부가가치세법(… 개정되기 전의 것)' 등 문자열 또는 null",
    "law_promulgation_no": "그 개정 법률·대통령령의 번호 또는 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'consideration'(받은 금액이 공급의 대가로서 공급가액에 들어가는가) | 'nonmonetary'(금전 외의 대가를 받은 공급의 시가 산정) | 'low_price'(부당하게 낮은 대가·무상 공급에 대한 시가 과세) | 'reduction'(에누리·환입·할인·장려금·경품·대손금을 공급가액에서 빼는가) | 'subsidy'(국고보조금·공공보조금) | 'land_building'(토지와 건물 등을 함께 공급한 경우 건물 등의 공급가액 구분·안분) | 'other'",
      "event_date": "쟁점 공급의 공급시기 YYYY-MM-DD(여러 과세기간에 걸치면 가장 이른 공급일, 과세기간만 나오면 그 과세기간 첫날. 제1기 1월 1일, 제2기 7월 1일). 판결문에 없으면 null",
      "before_date": "이 쟁점에 적용한 부가가치세법 또는 같은 법 시행령을 판결이 '(YYYY. M. D. … 개정되기 전의 것)'이라고 적었으면 그 개정일 가운데 가장 이른 날 YYYY-MM-DD(다른 법률의 개정일은 쓰지 않는다), 없으면 null",
      "authority_position": "과세관청(처분)이 쟁점 금액을 공급가액에 넣었으면(빼 주지 않았으면) 'include', 공급가액이 아니라고 보았으면(매입세액 불공제·합계표 기재 등의 전제로) 'exclude'. kind가 nonmonetary·low_price·land_building이면 null",

      "amount_nature": "kind consideration일 때 쟁점 금액의 성질: 'price'(대금·요금·수수료 자체, 그 범위나 액수) | 'late_interest'(대가의 지급 지연으로 받는 연체이자·연체료) | 'damages'(손해배상금·위약금 명목으로 받은 금액) | 'cost_pass'(공공요금·부담금·세금·경비처럼 공급자가 제3자에게 납부·지출하는 금액 상당을 거래상대방에게서 받은 것) | 'tip'(종업원 봉사료) | 'import_base'(보세구역 안 재화를 공급한 대가 중 세관장이 수입 부가가치세를 징수한 과세표준 해당액) | null",
      "received": "amount_nature price: 과세관청이 공급가액으로 본 금액 전부를 공급자가 거래상대방에게서 그 공급의 대가로 받았거나 받기로 했다고 법원이 인정했는가: true | false | null(법원이 확정하지 않음)",
      "overlap_claimed": "납세자가 같은 대가가 다른 매출로 이미 과세표준에 들어 있다(이중 산입)고 주장했는가: true | false | null",
      "overlap_found": "법원이 그 중복 산입을 인정했는가: true | false | null(판단하지 않음)",
      "in_exchange": "amount_nature damages: 그 금액과 맞바꾸어 재화의 인도·양도나 용역의 제공이 실제로 있었다고 법원이 보았는가: true | false | null",
      "customer_burden": "amount_nature cost_pass: 그 요금·부담금·비용이 본래 거래상대방이 사용·부담할 몫인가(법령·계약상 공급자 자신의 부담이거나 공급자가 자기 계산으로 지출하는 것이면 false): true | false | null",
      "separately_collected": "amount_nature cost_pass: 공급의 대가와 구분하여 징수했는가: true | false | null",
      "at_cost": "amount_nature cost_pass: 제3자에게 실제 납부한 금액 그대로(자체 기준 산정·수수료 가산 없이) 받았는가: true | false | null",
      "tip_separately_stated": "amount_nature tip: 봉사료를 세금계산서·영수증·신용카드매출전표 등에 대가와 구분하여 적었는가: true | false | null",
      "tip_paid_to_employee": "봉사료를 해당 종업원에게 지급한 사실이 확인되는가: true | false | null",
      "tip_booked_as_revenue": "사업자가 그 봉사료를 자기 수입금액으로 계상했는가: true | false | null",
      "tip_is_wage": "봉사료 명목 금액이 고객이 주는 봉사료가 아니라 사업자가 정해 종업원에게 주는 보수(성과급 등)의 실질이라고 법원이 보았는가: true | false | null",
      "customs_collected": "amount_nature import_base: 세관장이 그 재화의 수입에 대해 부가가치세를 징수했는가: true | false | null",
      "interest_amount": "amount_nature late_interest이고 공급시기가 1999년일 때 연체이자액(원, 정수) 또는 null",
      "interest_base": "그 연체이자의 기초가 된 공급가액(원, 정수) 또는 null",
      "delay_days": "지연일수(정수) 또는 null",

      "supply_is_goods": "kind nonmonetary·low_price: 재화의 공급이면 true, 용역의 공급(임대 포함)이면 false, 불명이면 null",
      "related_party": "kind low_price: 공급받은 자가 법령상 특수관계인인가: true | false | null",
      "gratuitous": "kind low_price: 대가를 전혀 받지 않았는가: true | false | null",
      "unduly_low": "kind low_price: 법원이 그 대가를 조세 부담을 부당하게 감소시킬 정도로 시가보다 (현저히) 낮다고(경제적 합리성이 없다고) 보았는가: true | false | null",
      "real_estate_lease": "kind low_price이고 무상 용역일 때 사업용 부동산의 임대용역인가: true | false | null",
      "valuation_method": "kind nonmonetary·low_price: 과세관청이 시가(과세표준)를 산정한 방법: 'comparable'(특수관계 없는 자와의 유사 거래 가격, 제3자 간 일반 거래 가격, 다른 거래처 요율) | 'received_value'(대가로 받은 재화·용역·현물의 가액이나 그 취득·신축원가) | 'appraisal'(감정평가법인의 감정가액) | 'formula'(법인세법 시행령 제89조④·소득세법 시행령 제98조④의 산식. 예: 자산 시가의 50%에 정기예금이자율을 곱한 임대료) | 'cost'(공급자가 그 공급에 들인 원가·공사비·사업비) | 'other' | null",
      "comparable_exists": "kind nonmonetary·low_price: 특수관계 없는 자와의 유사한 상황의 거래 가격이나 제3자 간 일반 거래 가격이 있다고 법원이 보았는가: true | false(그런 거래 실례가 없다, 과세관청·납세자가 든 사례는 유사 사례가 아니다) | null",
      "valuation_sound": "kind nonmonetary·low_price: 과세관청이 고른 비교 거래·감정·산식·원가가 그 공급의 객관적 교환가치를 합리적으로 반영한다고 법원이 보았는가: true | false | null",
      "reclamation_service": "공유수면 매립공사 용역의 공급인가: true | false | null",

      "reduction_type": "kind reduction: 빼 달라고 다투는 금액의 종류: 'price_cut'(품질·수량·인도·결제 등 공급조건 또는 그 불이행을 이유로 대금 자체를 깎거나 면제한 금액) | 'early_payment'(외상 미수금을 약정기일 전에 받으면서 깎아 준 금액) | 'incentive'(판매장려금·경품·사은품처럼 대가와 별도로 지급한 금전·물품) | 'bad_debt'(대손금) | 'returned'(환입된 재화의 가액) | 'lost_before_arrival'(도달 전 파손·훼손·멸실된 재화의 가액) | null",
      "tied_to_terms": "reduction_type price_cut: 그 감액이 품질·수량·인도·결제 그 밖의 공급조건(또는 약정한 공급조건대로 공급되지 않은 사정)에 따른 것인가: true | false | null",
      "after_supply": "reduction_type price_cut: 감액이 공급시기 뒤에 정해졌는가: true | false | null",
      "tax_period": "kind reduction: 처분 대상 과세기간. 'YYYY-1'(제1기) 또는 'YYYY-2'(제2기). 여러 과세기간이면 쟁점 금액이 과세표준에 들어간 과세기간. 불명이면 null",
      "adjust_date": "reduction_type price_cut이고 after_supply true: 감액·면제가 합의·확정된 날 YYYY-MM-DD 또는 null",

      "funded_by_subsidy": "kind subsidy: 공급자가 받은 금액의 재원이 국고보조금·공공보조금인가: true | false | null",
      "supplier_is_grantee": "kind subsidy: 공급자 자신이 보조금의 교부대상(보조사업의 수행자)으로서 그 보조금을 받았는가: true | false | null",
      "linked_to_supply": "kind subsidy: 그 보조금이 공급자가 한 재화·용역 공급의 대가로(공급과 직접 관련하여) 지급된 것인가: true | false | null",

      "split_stated": "kind land_building: 계약·실지거래가액에서 토지 가액과 건물 등 가액이 구분되어 있다고 법원이 보았는가: true | false(구분 불분명) | null",
      "appraisal_exists": "kind land_building: 납세자가 근거로 든 감정평가법인의 감정평가액이 있는가: true | false | null",
      "appraisal_sound": "kind land_building: 그 감정평가가 적정한 감정방법에 따른 공정·합리적인 것이라고 법원이 보았는가: true | false | null",
      "legal_split_exception": "kind land_building: 다른 법령에 따라 가액을 구분했거나, 함께 공급받은 뒤 건물 등을 철거하고 토지만 사용하는 경우인가: true | false | null",
      "declared_building": "kind land_building: 사업자가 구분한 건물 등의 가액(원, 정수) 또는 null",
      "apportioned_building": "kind land_building: 과세관청이 기준시가 등으로 안분계산한 건물 등의 가액(원, 정수) 또는 null",

      "holding": "쟁점 금액·산정방식에 관한 과세관청의 공급가액 판단(authority_position, 과세관청의 시가 산정·안분)을 대법원이 옳다고 보았으면 'lawful', 틀렸다고 보았으면 'unlawful', 필요한 사실을 원심이 심리하지 않아 대법원이 결론을 내지 않았으면 'undetermined', 그 밖이면 'other'. 처분 전체의 결론이 아니라 이 쟁점의 공급가액 판단만 본다(같은 처분이 신의칙·제척기간 등 다른 이유로 위법해도 이 쟁점은 공급가액 판단대로 쓰고, 다른 이유는 kind 'other' 쟁점으로 따로 적는다). 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'consideration' | 'not_consideration' | 'valuation_proper' | 'valuation_improper' | 'low_price' | 'not_low_price' | 'reduction' | 'not_reduction' | 'subsidy' | 'not_subsidy' | 'split_unclear' | 'split_clear' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에서 금액·거래·과세기간에 따라 결론이 다르면 쟁점을 나눈다(예: 일부 거래만 저가, 일부 감액만 해당 과세기간에 귀속).
- kind가 'other'가 아닌 쟁점은 그 kind의 사실 필드를 판결문에서 찾아 채운다. 다른 kind의 필드는 null.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 true/false로 적는다. 법원이 판단하지 않았거나 판결문에 없으면 null.
- 사실 필드에 결론을 옮겨 적지 않는다. 예: '과세표준에 포함된다'는 결론만 있고 구분 징수 여부가 판결문에 없으면 separately_collected는 null.
- 금액은 원 단위 정수, 날짜는 YYYY-MM-DD.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
