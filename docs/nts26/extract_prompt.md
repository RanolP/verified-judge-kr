# 판례 구조화 추출 지침 (국세기본법 제26조의2 국세 부과제척기간)

목적: 대법원 판결을 읽고 부과제척기간 판단만 JSON으로 구조화한다. Lean 4 형식화 모델(기간 계산: 세목·부정행위·무신고·특례 → 기간, 기산일 → 만료일, 부과처분일과 비교)의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "참조조문의 '구 국세기본법(… 개정되기 전의 것)' 문자열 또는 null",
    "law_promulgation_no": "그 공포번호 숫자 또는 null"
  },
  "is_26_2_main_issue": true,
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "tax_type": "'소득세' | '법인세' | '부가가치세' | '상속세' | '증여세' | '원천징수' | '기타:세목명'",
      "taxpayer_kind": "'개인' | '법인' | '원천징수의무자' | '제2차납세의무자' | '기타'",
      "tax_period": "과세기간·사업연도 또는 상속개시일·증여일(YYYY-MM-DD 또는 'YYYY 사업연도') 또는 null",
      "filing_due_date": "법정신고기한 YYYY-MM-DD 또는 null",
      "start_date": "법원이 인정한 제척기간 기산일('부과할 수 있는 날') YYYY-MM-DD 또는 null",
      "start_date_note": "기산일 판단 근거(신고기한 다음날, 납세의무 성립일, 원천징수 납부기한 다음날 등) 또는 null",
      "filed": "과세표준신고서를 법정신고기한 내 제출했는가: true | false | null",
      "fraud": "사기 기타 부정한 행위 인정: true | false | null",
      "fraud_note": "부정행위 판단 근거(이중장부, 허위 증빙, 단순 무신고·과소신고와 구별 등) 또는 null",
      "offshore": "역외거래 해당 여부: true | false | null",
      "period_years_applied": "법원이 적용한 기간(년 정수) 또는 null",
      "assessment_date": "부과처분(납세고지) 일자 YYYY-MM-DD 또는 null",
      "special_rule": "제2항 이하 특례(불복 결정·판결 후 1년, 경정청구 후 2개월, 상호합의, 명의대여 실제귀속자 등)를 판단했으면 '어떤 특례' + 적용 여부 요약, 아니면 null",
      "special_rule_applies": "true | false | null",
      "special_base_date": "특례 기산일(결정·판결 확정일 등) YYYY-MM-DD 또는 null",
      "special_scope_note": "특례가 미치는 범위(같은 과세단위, 같은 납세자, 판결 따른 처분인지 등) 판단 요약 또는 null",
      "expired_holding": "이 쟁점에서 대법원 판단이 '제척기간이 지나 부과 불가'이면 'expired', '기간 안이라 부과 가능'이면 'not_expired', 제척기간 판단이 아닌 다른 점이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 부과제척기간과 무관한 쟁점은 issues에 넣지 않는다(징수권 소멸시효 제27조는 'other'로 적는다).
- 날짜는 판결문에 적힌 것만. 계산해 넣었으면 note에 그렇다고 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
