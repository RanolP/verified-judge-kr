# 판례 구조화 추출 지침 (부가가치세법 매입세액 공제·불공제: 구법 제17조, 2013. 7. 1. 이후 제38조·제39조)

목적: 대법원 판결을 읽고 매입세액 공제 여부 판단만 JSON으로 구조화한다. Lean 4 형식화 모델(불공제 사유 → 공제·불공제)의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 부가가치세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "supply_period": "문제된 매입(공급) 시기 YYYY-MM-DD, 과세기간만 알면 그 시작일, 없으면 null",
      "invoice_received": "세금계산서(또는 신용카드매출전표 등)를 발급받았는가: true | false | null",
      "invoice_kind": "'tax_invoice' | 'card_slip' | 'none' | null",
      "invoice_defect": "세금계산서 하자: 'none'(하자 없음) | 'false_supplier'(공급자가 실제와 다름: 명의위장·자료상) | 'false_amount'(금액 등 실제와 다름) | 'no_supply'(실물거래 없음·가공) | 'missing_item'(필요적 기재사항 누락·착오) | 'false_date'(작성일자가 공급시기와 다름) | 'other' | null",
      "defect_note": "하자 내용 한두 문장 또는 null",
      "good_faith": "공급받는 자가 명의위장 등 사실을 알지 못했고 알지 못한 데 과실이 없었는가(선의·무과실): true | false | null. 판단 없으면 null",
      "other_facts_confirm": "그 밖의 기재사항이나 다른 자료로 거래사실이 확인되는가(시행령 단서 사유): true | false | null",
      "date_within_period": "작성일자가 공급시기와 다르지만 같은 과세기간 안인가(또는 확정신고기한까지 발급): true | false | null",
      "business_related": "사업과 관련된 매입인가: true | false | null",
      "excluded_category": "불공제 대상 유형: 'entertainment'(접대비) | 'passenger_car'(비영업용 소형승용차) | 'exempt_business'(면세사업 관련) | 'land'(토지 관련) | 'pre_registration'(사업자등록 전 매입) | 'none' | 'other' | null",
      "registration_note": "등록 전 매입이면 등록신청일·공급시기 관계 또는 null",
      "payer_is_supplied": "세금계산서상 공급받는 자가 실제로 재화·용역을 공급받은 자인가(실질 귀속): true | false | null",
      "holding": "대법원 판단이 '매입세액 공제'이면 'deductible', '불공제'이면 'not_deductible', 공제 여부가 아닌 다른 점(가산세만, 소송법, 다른 조문)이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'invoice_defect' | 'bad_faith' | 'good_faith' | 'confirmed_by_other' | 'not_business' | 'excluded_category' | 'pre_registration' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 매입세액 공제 여부와 무관한 쟁점은 넣지 않는다(가산세·공급시기 자체·납세의무자 판단만 있는 쟁점 등은 holding 'other'로 넣거나 생략).
- 여러 거래를 한꺼번에 판단하면 결론이 같은 묶음을 한 쟁점으로 적는다.
- 날짜는 판결문에 적힌 것만. 계산해 넣었으면 note에 그렇다고 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
