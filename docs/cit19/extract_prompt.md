# 판례 구조화 추출 지침 (법인세 손금: 법인세법 제19조, 구 법인세법 제9조, 손금불산입 규정)

목적: 대법원 판결을 읽고 '문제된 지출(손실·비용)을 손금에 산입할 수 있는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
손금 산입 여부가 아닌 쟁점(익금 여부, 귀속시기, 소득처분, 부당행위계산 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 법인세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'deduction'(손금 산입 여부) | 'other'",
      "event_date": "사업연도 말 YYYY-MM-DD 또는 null",
      "expense_type": "'salary'(임원 보수·상여·퇴직금) | 'entertainment'(접대비) | 'donation'(기부금) | 'illegal'(위법·사회질서 위반 지출: 리베이트·뇌물·담합 등) | 'loss'(손실·대손·평가손) | 'interest'(지급이자) | 'other' | null",
      "business_related": "법인의 사업과 관련된 지출인가: true | false | null",
      "ordinary_or_revenue": "일반적으로 인정되는 통상적인 것이거나 수익과 직접 관련된 것인가: true | false | null",
      "actually_spent": "실제로 지출되었거나 손실이 확정되었는가(가공비용·미확정 손실이 쟁점일 때): true | false | null",
      "statutory_disallow": "법인세법·시행령의 손금불산입 규정(한도 초과, 업무무관, 과다 보수, 벌금·과태료 등)에 해당하는가: true | false | null",
      "against_social_order": "지출 자체가 사회질서에 심히 반하는가: true | false | null",
      "holding": "대법원 판단이 '손금 산입 가능'이면 'deductible', '손금 불산입'이면 'not_deductible', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'business' | 'not_business' | 'not_ordinary' | 'not_spent' | 'statutory' | 'social_order' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 지출의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
