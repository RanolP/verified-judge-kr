# 판례 구조화 추출 지침 (부가가치세 면세: 구 부가가치세법 제12조, 2013. 7. 1. 이후 부가가치세법 제26조, 조세특례제한법 제106조, 각 시행령)

목적: 대법원 판결을 읽고 '문제된 재화·용역의 공급이 부가가치세 면세 대상인가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
면세포기·매입세액 불공제·공통매입세액 안분·과세표준만 다룬 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 부가가치세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'exemption'(면세 여부) | 'other'",
      "event_date": "공급일 또는 과세기간 말 YYYY-MM-DD 또는 null",
      "category": "'food'(미가공 식료품·농축수산물) | 'medical'(의료보건 용역) | 'education'(교육 용역) | 'finance'(금융·보험 용역) | 'housing'(주택과 부수토지 임대) | 'land'(토지 공급) | 'housing_build'(국민주택 공급·건설용역, 조특법) | 'culture'(도서·신문·예술·문화·도서관 등) | 'public'(국가·지자체 등 공급·공익단체) | 'personal_service'(저술가 등 인적용역) | 'other' | null",
      "in_listed_scope": "공급된 재화·용역이 법·시행령이 열거한 면세 범위(정의)에 들어가는가: true | false | null",
      "licensed": "법령이 요구하는 인가·허가·등록·자격(예: 교육기관 인가, 의료인 자격)을 갖추었는가(그 요건이 쟁점일 때만): true | false | null",
      "incidental": "면세 재화·용역의 공급에 통상적으로 부수되는 공급인가(부수공급이 쟁점일 때만): true | false | null",
      "cosmetic": "미용 목적 성형·동물진료 등 나중에 과세로 바뀐 의료 용역인가(쟁점일 때만): true | false | null",
      "separate_supply": "면세 대상과 별개의 독립된 과세 공급으로 보았는가(예: 주택 임대와 별개의 숙박업, 토지와 별개의 건물·조성용역): true | false | null",
      "holding": "대법원 판단이 '면세'면 'exempt', '과세'면 'taxable', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'in_scope' | 'out_of_scope' | 'unlicensed' | 'incidental' | 'separate_supply' | 'cosmetic' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 거래·기간의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
