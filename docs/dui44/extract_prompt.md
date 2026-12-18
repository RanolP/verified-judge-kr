# 판례 구조화 추출 지침 (음주운전·음주측정거부: 도로교통법 제44조, 제148조의2, 구 도로교통법 제41조·제107조의2, 제2조 '운전' 정의)

목적: 대법원 판결을 읽고 '음주운전죄 또는 음주측정거부죄가 성립하는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
두 죄의 성립과 무관한 쟁점(양형, 면허취소 처분의 재량, 위험운전치사상 등 다른 죄, 절차)은 kind 'other'.
운전면허 취소·정지 처분 취소소송(행정)도 '음주운전 해당 여부'가 쟁점이면 포함하고, 처분 적법을 '성립'으로 본다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 도로교통법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'drunk_driving'(술에 취한 상태에서의 운전) | 'refusal'(음주측정 불응) | 'other'",
      "event_date": "운전(또는 측정 요구) 일자 YYYY-MM-DD 또는 null",
      "driving": "자동차등을 '운전'했는가(발진 조작, 시동만 건 경우 등 운전 개념): true | false | null",
      "on_road": "운전 장소가 도로교통법상 '도로'인가(아파트 단지 내 통로, 주차장 등이 도로인가): true | false | null",
      "bac": "법원이 인정한(또는 위드마크 공식으로 추산해 인정한) 운전 당시 혈중알코올농도(% 숫자, 예 0.052) 또는 null",
      "bac_proven": "운전 당시 혈중알코올농도가 처벌기준치 이상임이 합리적 의심 없이 증명되었는가(상승기 측정, 위드마크 적용 오류 등이 쟁점일 때): true | false | null",
      "suspicion": "refusal일 때 운전자가 술에 취한 상태에 있었다고 인정할 만한 상당한 이유가 있었는가: true | false | null",
      "refused": "refusal일 때 측정 요구에 불응했는가(호흡측정 불응 의사가 객관적으로 명백한가): true | false | null",
      "lawful_request": "측정 요구가 적법했는가(위법한 체포·강제연행 상태에서의 요구가 아닌가, 채혈 절차 적법성 포함): true | false | null",
      "holding": "대법원 판단이 '죄 성립(유죄) 또는 처분 적법'이면 'lawful', '불성립(무죄) 또는 처분 위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'established' | 'not_driving' | 'not_road' | 'below_threshold' | 'not_proven' | 'no_suspicion' | 'not_refused' | 'unlawful_request' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 공소사실·처분의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
