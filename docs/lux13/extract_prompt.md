# 판례 구조화 추출 지침 (사치성 재산 중과: 구 지방세법 제112조 제2항(취득세)·제188조(재산세), 2011. 1. 1. 이후 지방세법 제13조 제5항·제111조)

목적: 대법원 판결을 읽고 '문제된 재산이 중과 대상 사치성 재산(별장, 골프장, 고급주택, 고급오락장, 고급선박)에 해당해 중과세율이 적용되는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
과세표준 산정, 비업무용 토지, 대도시 법인 중과, 신고·가산세만 다룬 쟁점은 kind 'other'.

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
      "kind": "'luxury'(사치성 재산 해당 여부) | 'other'",
      "event_date": "취득일(취득세) 또는 과세기준일(재산세) YYYY-MM-DD 또는 null",
      "tax": "'acquisition' | 'property' | null",
      "category": "'villa'(별장) | 'golf'(골프장) | 'luxury_house'(고급주택) | 'entertainment'(고급오락장) | 'ship'(고급선박) | null",
      "house_type": "고급주택이면 'detached'(단독) | 'apartment'(공동주택), 아니면 null",
      "building_area": "주거용 건물 연면적(㎡, 공동주택은 전용면적) 숫자 또는 null",
      "land_area": "부속토지 면적(㎡) 숫자 또는 null",
      "value": "법원이 인정한 시가표준액·과세시가표준액(원) 숫자 또는 null",
      "amenity": "엘리베이터·에스컬레이터·67㎡ 이상 수영장 등 법정 시설이 있는가: true | false | null",
      "residential_use": "별장 쟁점에서 상시 주거용으로 쓰였는가(상시 주거면 별장 아님): true | false | null",
      "registered_member_golf": "골프장 쟁점에서 회원제 골프장으로 등록되었는가(대중골프장이면 false): true | false | null",
      "entertainment_actual": "고급오락장 쟁점에서 법정 영업(유흥주점 객실·무도장 등)의 실제 영업 형태·면적 요건을 충족하는가: true | false | null",
      "change_of_use_exception": "취득 후 정해진 기간(30일 등) 안에 사치성 용도가 아닌 용도로 바꾸려 공사를 착공했거나, 착공하지 못한 데 정당한 사유가 있어 중과 예외에 해당하는가: true | false | null",
      "part_of_land": "중과 대상 건축물의 부속토지 범위 쟁점이면 그 토지가 부속토지에 포함되는가: true | false | null",
      "holding": "대법원 판단이 '중과 적법'이면 'heavy', '중과 불가'면 'not_heavy', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'below_threshold' | 'residential' | 'public_golf' | 'not_entertainment' | 'change_of_use' | 'not_attached_land' | 'all_met' | 'invalid_decree'(시행령 무효) | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜·면적·금액은 판결문에 적힌 것만. 한 판결에 여러 재산·처분이 있고 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
