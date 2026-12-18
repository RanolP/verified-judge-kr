# 판례 구조화 추출 지침 (양도소득세의 '양도' 해당 여부: 소득세법 제88조, 제94조)

목적: 대법원 판결을 읽고 '자산의 양도'(양도소득세 과세대상인 양도) 해당 여부 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
양도시기·취득시기, 양도가액·취득가액 산정, 실지거래가액, 비과세·감면(1세대1주택 등), 세율만 다룬 쟁점은
양도 해당 여부가 아니므로 issue로 넣지 않거나 kind 'other'로 넣는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 소득세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'transfer'(양도 해당 여부 쟁점) | 'other'",
      "event_date": "문제된 이전(잔금·등기) 날짜 YYYY-MM-DD 또는 null",
      "cause": "이전 원인: 'sale'(매매) | 'exchange'(교환) | 'in_kind'(현물출자) | 'gift_with_debt'(부담부증여) | 'divorce_division'(이혼 재산분할) | 'alimony'(위자료·양육비 등 채무 대신 이전) | 'security'(양도담보) | 'nominee_return'(명의신탁 해지·반환) | 'nominee_transfer'(명의신탁·수탁자 앞 이전) | 'readjustment'(환지·재개발 등 권리변환) | 'partition'(공유물 분할) | 'auction'(경매·공매) | 'expropriation'(수용) | 'trust'(신탁) | 'other' | null",
      "for_value": "대가(대금, 채무 소멸, 주식 등)를 받고 이전했는가: true | false | null",
      "actually_transferred": "대금 청산 또는 이전등기 등으로 사실상 이전되었는가: true | false | null",
      "contract_void": "계약이 무효이거나 취소되었는가(토지거래허가 미허가, 강행법규 위반 등): true | false | null",
      "proceeds_retained": "무효·취소에도 양도인이 대금을 반환하지 않고 보유하는가: true | false | null",
      "rescinded": "계약이 해제(합의해제 포함)되었는가: true | false | null",
      "security_settled": "양도담보·가등기담보에서 채무불이행으로 정산(귀속정산·처분정산)이 끝났는가: true | false | null",
      "debt_assumed": "부담부증여에서 수증자가 채무를 실제로 인수했는가: true | false | null",
      "taxpayer_is_owner": "과세된 사람이 그 자산의 실질 소유자(명의신탁자 포함)인가: true | false | null",
      "holding": "대법원 판단이 '양도에 해당(과세 대상)'이면 'transfer', '해당하지 않음'이면 'not_transfer', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다. 심리미진으로 사실이 미정이면 'undetermined'.",
      "holding_reason": "'not_for_value' | 'not_transferred' | 'void' | 'void_but_retained' | 'rescinded' | 'security' | 'divorce_division' | 'nominee' | 'all_met' | 'other'",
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
