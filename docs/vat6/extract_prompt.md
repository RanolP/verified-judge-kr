# 판례 구조화 추출 지침 (부가가치세 '재화의 공급' 해당 여부: 구 부가가치세법 제6조, 현행 제9조·제10조)

목적: 대법원 판결을 읽고 '그 거래(또는 행위)가 부가가치세 과세대상인 재화의 공급인가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
공급시기, 공급가액(과세표준), 영세율·면세, 매입세액 공제, 세금계산서, 용역의 공급만 다룬 쟁점은 kind 'other'로 넣는다.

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
      "kind": "'supply'(재화의 공급 해당 여부) | 'other'",
      "event_date": "거래일 YYYY-MM-DD 또는 null",
      "cause": "거래 유형: 'sale'(매매 등 계약상 원인) | 'business_transfer'(사업의 양도 주장) | 'auction'(경매·공매) | 'expropriation'(수용) | 'security'(담보 제공·양도담보) | 'self_supply'(자가공급·개인적 공급·사업상 증여) | 'closure_remaining'(폐업 시 잔존재산) | 'in_kind'(현물출자) | 'trust'(신탁) | 'compensation'(손해배상·위약금) | 'other' | null",
      "supplier_is_business": "공급자가 사업상 독립적으로 재화를 공급하는 사업자인가: true | false | null",
      "for_consideration": "대가를 받는가(사업상 증여 등 의제 공급 제외): true | false | null",
      "comprehensive_succession": "사업양도라면 사업장별로 사업에 관한 모든 권리·의무를 포괄적으로 승계했는가(사업의 동일성 유지): true | false | null",
      "transferee_taxable": "사업양도라면 양수인이 과세사업자(면세사업 전용·비사업자가 아님)인가: true | false | null",
      "proxy_payment": "사업양도에서 양수인이 부가가치세를 대리납부했는가: true | false | null",
      "input_tax_deducted": "자가공급·개인적 공급·폐업 잔존재산이라면 그 재화의 매입세액을 공제받았는가: true | false | null",
      "holding": "대법원 판단이 '재화의 공급에 해당(과세)'이면 'supply', '해당하지 않음'이면 'not_supply', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'business_transfer' | 'not_business' | 'no_consideration' | 'security' | 'auction' | 'not_comprehensive' | 'no_input_deduction' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜는 판결문에 적힌 것만.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
