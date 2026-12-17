# 판례 구조화 추출 지침 (소득 구분: 소득세법 제19조 사업소득, 제20조 근로소득, 제21조 기타소득 및 구법 대응 조문)

목적: 대법원 판결을 읽고 '문제된 소득을 어느 소득으로 구분하는 것이 옳은가(과세관청의 구분이 적법한가)' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
소득 구분이 아닌 쟁점(귀속시기, 필요경비 계산, 원천징수 절차 등)은 kind 'other'. 이자·배당·양도·퇴직소득과의 구분이 쟁점이면 kind 'classification'으로 하고 해당 값을 쓴다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 소득세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'classification'(소득 구분) | 'other'",
      "event_date": "소득 귀속연도 말 또는 지급일 YYYY-MM-DD 또는 null",
      "assessed_as": "과세관청(또는 원천징수의무자)이 구분한 소득: 'business' | 'employment' | 'other_income' | 'interest' | 'dividend' | 'capital_gain' | 'retirement' | 'not_income'(과세대상 아님) | null",
      "correct_as": "대법원이 옳다고 본 구분(같은 값 목록). 판단하지 않았으면 null",
      "employment_relation": "고용관계 또는 이와 유사한 계약에 따라 근로를 제공하고 받은 대가인가: true | false | null",
      "continuous": "영리 목적의 계속성·반복성(사업성)이 있는가: true | false | null",
      "listed_other": "소득세법이 열거한 기타소득 항목(사례금, 강연료, 위약금·배상금 등)에 해당하는가: true | false | null",
      "statutory_exclusion": "법령상 그 구분에서 명시적으로 제외(또는 포함)하는 규정이 결론을 정했는가: true | false | null",
      "holding": "대법원 판단이 '과세관청 구분 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'employment' | 'business' | 'listed_other' | 'not_listed' | 'statutory' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 납세자가 원고이고 과세관청이 근로소득으로 과세한 것을 다투면 assessed_as는 'employment', correct_as는 법원이 본 구분.
- 한 판결에 여러 소득의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
