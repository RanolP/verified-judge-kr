# 판례 구조화 추출 지침 (소득처분: 법인세법 제67조, 시행령 제106조, 구 법인세법 제32조 제5항·구 시행령 제94조의2)

목적: 대법원 판결을 읽고 '법인의 익금산입액(사외유출액)에 대한 소득처분(배당·상여·기타사외유출·기타소득, 대표자 인정상여)과 그에 따른 원천징수·소득세 부과가 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
익금산입 자체(손금 부인 사유), 소득금액변동통지의 처분성·절차만 다룬 쟁점, 원천징수 가산세만 다룬 쟁점은 kind 'other'.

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
      "kind": "'disposition'(소득처분의 적법 여부) | 'other'",
      "event_date": "문제된 사업연도 말 또는 귀속연도 말 YYYY-MM-DD 또는 null",
      "disposition": "과세관청이 한 처분: 'dividend'(배당) | 'bonus'(상여) | 'other_outflow'(기타사외유출) | 'other_income'(기타소득) | 'retained'(유보) | null",
      "recipient": "법원이 인정한 귀속자: 'shareholder'(주주·출자자, 임원·직원 아님) | 'officer'(임원) | 'employee'(직원) | 'corporation_or_business'(법인 또는 국내 사업자, 그 소득에 이미 과세) | 'other_person' | 'unclear'(귀속 불분명) | 'representative'(대표자) | null",
      "outflow": "익금산입액이 실제로 사외에 유출되었는가(유출되지 않았으면 유보): true | false | null",
      "estimated": "추계결정에 따른 소득금액(결정 소득과 대차대조표상 당기순이익 차액 등)인가: true | false | null",
      "real_representative": "대표자 인정상여 사안에서 그 사람이 실질적으로 회사를 운영한 대표자인가(명목상 대표자면 false): true | false | null",
      "already_taxed_recipient": "귀속자(법인·사업자)의 소득으로 이미 과세표준에 포함되었는가: true | false | null",
      "recovered": "사외유출 후 법인이 회수했거나 회수 의사가 명확한가(특별한 사정): true | false | null",
      "holding": "대법원 판단이 '소득처분(과 그에 따른 과세) 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'recipient_match'(귀속자에 맞는 처분) | 'recipient_mismatch' | 'not_outflow' | 'nominal_rep'(명목상 대표자) | 'unclear_to_rep'(귀속 불분명 → 대표자) | 'estimated_to_rep' | 'recovered' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 사업연도·여러 귀속자의 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 법원이 사실로 인정·부정한 것(귀속자, 유출 여부, 대표자 실질)은 null로 두지 말고 해당 필드에 적는다.
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
