# 판례 구조화 추출 지침 (교통사고처리 특례: 교통사고처리 특례법 제3조 제2항·제4조, 구법 대응 조문)

목적: 대법원 판결을 읽고 '교통사고로 인한 업무상과실치상죄(또는 중과실치상죄, 재물손괴)에 대해 공소를 제기할 수 있는가(특례 배제 여부)' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
특례 적용 여부와 무관한 쟁점(치사죄 성립, 과실 유무만, 양형, 위험운전치사상 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 교통사고처리 특례법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'exception'(특례 배제 사유·보험 특례로 공소 제기 가능 여부가 결론을 좌우) | 'other'",
      "event_date": "사고일 YYYY-MM-DD 또는 null",
      "injury_only": "결과가 치상(또는 재물손괴)인가(사망이면 false): true | false | null",
      "fled": "구호조치 없이 도주(또는 피해자 유기 도주)했는가, 음주측정 불응 포함: true | false | null",
      "exception_item": "제3조 제2항 단서 각 호 중 해당한다고 다투어진 사유: 'signal'(신호·지시 위반) | 'centerline'(중앙선 침범·횡단·유턴·후진 위반) | 'speeding'(제한속도 20km/h 초과) | 'overtaking'(앞지르기 방법·금지 위반) | 'railroad'(철길건널목) | 'crosswalk'(횡단보도 보행자 보호의무) | 'unlicensed'(무면허) | 'drunk'(음주·약물) | 'sidewalk'(보도 침범) | 'passenger'(승객 추락방지) | 'school_zone'(어린이보호구역) | 'cargo'(화물 고정) | 'other' | null",
      "exception_met": "그 단서 사유의 요건(예: 중앙선 침범이 운행상 과실로 인한 것인지, 부득이한 사유가 없는지, 그 위반이 사고의 직접 원인인지)을 충족하는가: true | false | null",
      "insured": "종합보험·공제에 가입했는가(제4조): true | false | null",
      "serious_injury": "피해자가 중상해(생명 위험, 불구, 불치·난치 질병)를 입었는가: true | false | null",
      "victim_consent": "피해자가 처벌을 원하지 않는 의사를 표시(합의)했는가(제3조 제2항 본문 반의사불벌): true | false | null",
      "holding": "대법원 판단이 '공소 제기 가능(특례 배제, 유죄 또는 공소기각 부당)'이면 'lawful', '공소 제기 불가(공소기각이 맞음)'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'exception_applies' | 'exception_not_met' | 'insured' | 'consent' | 'serious_injury' | 'fled' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 사고·피해자의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
