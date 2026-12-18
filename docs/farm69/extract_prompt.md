# 판례 구조화 추출 지침 (자경농지 양도소득세 감면·비과세: 조세특례제한법 제69조, 구 조세감면규제법 제55조 등, 구 소득세법 제5조 제6호 등 자경농지 비과세, 각 시행령)

목적: 대법원 판결을 읽고 '양도한 토지가 자경농지 감면(또는 비과세) 요건을 갖추었는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
감면 한도액 계산, 양도가액 산정, 신고·가산세만 다룬 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 조세특례제한법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'farm'(자경농지 감면·비과세 요건 해당 여부) | 'other'",
      "event_date": "양도일 YYYY-MM-DD 또는 null",
      "regime": "'reduction'(감면: 조감법·조특법) | 'exemption'(구 소득세법상 비과세) | 'replacement'(대토 감면) | null",
      "years_farmed": "법원이 인정한 자경 기간(년, 소수 가능) 숫자 또는 null",
      "required_years": "판결이 적용한 요구 기간(년) 숫자 또는 null",
      "resident": "농지 소재지(또는 연접 시·군·구, 일정 거리 이내)에 거주(재촌)했는가: true | false | null",
      "self_cultivation": "직접 경작(상시 종사 또는 농작업의 1/2 이상 자기 노동)했는가: true | false | null",
      "farmland_at_transfer": "양도일 현재 농지(전·답·과수원으로 실제 경작에 쓰임)인가: true | false | null",
      "urban_excluded": "주거·상업·공업지역 편입, 환지예정지 지정 등으로 감면이 배제되는 사유에 해당하는가: true | false | null",
      "holding": "대법원 판단이 '감면·비과세 요건 충족'이면 'qualifies', '불충족'이면 'not_qualifies', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'years'(기간 미달) | 'not_resident' | 'not_self'(직접 경작 아님) | 'not_farmland' | 'urban' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 필지·여러 원고의 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
