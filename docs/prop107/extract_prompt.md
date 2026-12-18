# 판례 구조화 추출 지침 (재산세 납세의무자: 구 지방세법 제183조, 2011. 1. 1. 이후 지방세법 제107조)

목적: 대법원 판결을 읽고 '이 사람이 그 재산의 재산세(구 종합토지세 포함) 납세의무자인가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
과세대상 구분·세율·과세표준·비과세·감면·분리과세만 다룬 쟁점은 kind 'other'로 넣는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 지방세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'taxpayer'(납세의무자 여부) | 'other'",
      "base_date": "과세기준일 YYYY-MM-DD 또는 null(재산세는 매년 6월 1일)",
      "taxpayer_role": "과세된 사람의 지위: 'registered_owner'(공부상 소유자) | 'buyer'(매수인) | 'seller'(매도인) | 'trustee'(신탁법상 수탁자) | 'truster'(위탁자) | 'nominee_holder'(명의수탁자) | 'nominee_truster'(명의신탁자) | 'heir'(상속인) | 'user'(사용자) | 'other' | null",
      "registered_owner": "과세기준일 현재 공부상(등기부·대장) 소유자인가: true | false | null",
      "actual_owner": "과세기준일 현재 사실상 소유자(대금 완납 등 사실상 취득)인가: true | false | null",
      "price_paid_before_base": "매매라면 과세기준일 전에 잔금을 사실상 지급했는가: true | false | null",
      "trust_property": "신탁법상 신탁재산인가: true | false | null",
      "change_reported": "소유권 변동·사실상 소유자 신고 등 법정 신고를 했는가: true | false | null",
      "owner_unknown": "소유권 귀속이 분명하지 않아 사용자에게 과세한 사안인가: true | false | null",
      "inheritance_unregistered": "상속등기가 안 되었고 사실상 소유자 신고도 없는 상속재산인가: true | false | null",
      "holding": "대법원 판단이 '이 사람이 납세의무자'면 'liable', '아니다'면 'not_liable', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'actual_owner' | 'not_actual_owner' | 'registered_presumption' | 'trust_rule' | 'nominee' | 'inheritance' | 'user' | 'other'",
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
