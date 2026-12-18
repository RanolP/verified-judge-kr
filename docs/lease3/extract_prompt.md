# 판례 구조화 추출 지침 (주택임대차 대항력·우선변제권·소액임차인 최우선변제: 주택임대차보호법 제3조·제3조의2·제8조)

목적: 대법원 판결을 읽고 '임차인이 대항력·우선변제권·최우선변제권을 주장할 수 있는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
위 세 가지 권리의 성립·순위와 무관한 쟁점(차임, 계약갱신, 보증금 반환 일반, 상가임대차, 절차 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 주택임대차보호법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'opposability'(대항력: 양수인·경락인 등 제3자에 대한 대항) | 'priority'(확정일자 우선변제권: 경매·공매 배당 순위) | 'small'(소액임차인 최우선변제) | 'other'",
      "event_date": "kind가 small이면 그 주택의 최선순위 담보물권(근저당권 등) 설정일, 그 밖에는 임차인이 대항요건을 갖춘 날 YYYY-MM-DD 또는 null",
      "genuine_lease": "주택임대차의 실체가 있는가(가장임차인·통정허위표시가 아닌가, 주거용 건물인가): true | false | null",
      "delivered": "주택을 인도받아 점유했는가: true | false | null",
      "resident_registration": "주민등록(전입신고)이 임대차 공시방법으로 유효한가(지번 정확성, 가족 주민등록 포함): true | false | null",
      "maintained": "대항요건(점유·주민등록)이 필요한 시점(배당요구 종기, 경락 등)까지 계속 유지되었는가: true | false | null",
      "before_senior": "대항요건을 갖춘 다음날이 경매로 소멸하는 최선순위 담보권·가압류·압류 등기보다 앞서는가(opposability에서 경락인에게 대항할 때): true | false | null",
      "fixed_date": "임대차계약서에 확정일자를 받았는가(priority일 때): true | false | null",
      "claim_filed": "경매절차에서 배당요구 종기까지 배당요구를 했는가(배당요구가 필요한 경우만): true | false | null",
      "deposit_won": "보증금(원, 정수; 차임이 있으면 판결이 환산한 금액) 또는 null",
      "region": "'seoul' | 'overcrowded'(수도권정비계획법상 과밀억제권역, 서울 제외) | 'metro_city'(광역시 등) | 'other' | null",
      "small_by_court": "법원이 소액임차인(보증금이 시행령 기준 이하)에 해당한다고 판단했는가: true | false | null",
      "before_auction_reg": "kind가 small이면 경매개시결정 등기 전에 대항요건을 갖추었는가: true | false | null",
      "holding": "대법원 판단이 '임차인이 그 권리를 주장할 수 있다(임차인 승)'이면 'lawful', '없다'면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'protected' | 'not_genuine' | 'no_requisites' | 'not_maintained' | 'after_senior' | 'no_fixed_date' | 'no_claim' | 'not_small' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 원고·피고 중 누가 임차인인지와 관계없이, holding은 '임차인의 권리 인정 여부'로 쓴다.
- 한 판결에 여러 임차인·권리의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
