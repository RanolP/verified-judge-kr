# 판례 구조화 추출 지침 (저가양수·고가양도에 따른 이익의 증여: 상속세 및 증여세법 제35조, 구 상속세법 제34조의2·제35조)

목적: 대법원 판결을 읽고 '저가양수 또는 고가양도로 증여세가 과세되는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
시가 산정 방법 자체(보충적 평가방법의 적법성), 증여재산가액 계산, 신고·가산세만 다룬 쟁점은 kind 'other'로 넣는다.
다만 시가가 얼마로 인정되었는지는 숫자로 적는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세 및 증여세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'low_high'(저가양수·고가양도 증여 해당 여부) | 'other'",
      "event_date": "양수·양도일 YYYY-MM-DD 또는 null",
      "direction": "'low_purchase'(저가양수: 수증자가 양수인) | 'high_sale'(고가양도: 수증자가 양도인) | null",
      "related": "양도인과 양수인이 특수관계인인가: true | false | null",
      "market_value": "법원이 인정한(또는 다툼 없는) 시가, 원 단위 숫자 또는 null",
      "price": "실제 거래 대가, 원 단위 숫자 또는 null",
      "justifiable_reason": "거래 관행상 정당한 사유가 있는가(특수관계 없는 거래에서 주로 쟁점): true | false | null",
      "market_value_established": "시가가 적법하게 산정·증명되었는가(과세관청이 시가 증명에 실패했으면 false): true | false | null",
      "is_public_auction_or_listed": "공매·경매 또는 상장주식 장내거래 등 법령상 적용 제외 거래인가: true | false | null",
      "holding": "대법원 판단이 '증여세 과세 적법'이면 'taxable', '과세 불가'면 'not_taxable', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'below_threshold'(차액 기준 미달) | 'not_related' | 'justifiable' | 'no_market_value' | 'excluded_transaction' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜는 판결문에 적힌 것만. 금액은 판결문 숫자를 원 단위로(주당 가액만 있으면 주당 가액끼리 market_value·price에 넣고 note에 적는다).
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
