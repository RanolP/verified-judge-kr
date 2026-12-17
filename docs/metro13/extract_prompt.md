# 판례 구조화 추출 지침 (대도시 내 법인 부동산 취득 중과: 구 지방세법 제138조 제1항(등록세)·제112조 제3항(취득세, 본점·주사무소 신·증축), 2011. 1. 1. 이후 지방세법 제13조 제1항·제2항)

목적: 대법원 판결을 읽고 '대도시(수도권 과밀억제권역) 안 법인 관련 부동산 취득·등기에 중과세율이 적용되는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
비업무용 토지 중과(구 제112조 제2항), 사치성 재산(별장·골프장·고급주택·고급오락장) 중과, 과세표준, 신고·가산세, 부과제척기간만 다룬 쟁점은 kind 'other'로 넣는다.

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
      "kind": "'metro_heavy'(대도시 법인 중과 해당 여부) | 'other'",
      "event_date": "문제된 부동산 취득일 또는 등기일 YYYY-MM-DD 또는 null",
      "tax": "'registration'(등록세) | 'acquisition'(취득세) | null",
      "in_metro": "부동산이 대도시(과밀억제권역) 안에 있는가: true | false | null",
      "trigger": "'establishment'(법인 설립) | 'branch'(지점·분사무소 설치) | 'relocation'(본점·지점의 대도시 전입) | 'head_office_build'(본점·주사무소용 건축물 신축·증축) | 'other' | null",
      "trigger_recognized": "법원이 그 계기(설립·지점 설치·전입 등)가 법령상 요건대로 있었다고 인정했는가. 예: 인적·물적 설비를 갖춘 지점이 아니면 false, 휴면법인 인수를 '설립'으로 보지 않았으면 false: true | false | null",
      "dormant_company": "휴면법인(사업실적 없는 법인)의 주식을 인수해 임원·목적 등을 바꾼 경우인가: true | false | null",
      "within_5y": "취득·등기가 설립·설치·전입 이후 5년 이내인가(또는 설립 후 5년 미만 법인인가): true | false | null",
      "related_to_trigger": "취득·등기가 그 설립·설치·전입에 '따른'(그것을 위한·그것과 관련된) 것인가. 지점용이 아닌 다른 지점·용도 부동산, 분양·매매용이면 false: true | false | null",
      "excluded_industry": "중과 제외 업종(대도시 중과 제외 업종: 사회간접자본시설사업, 도시형 공장, 주택건설사업 등)에 해당하는가: true | false | null",
      "direct_use": "제외 업종에 정해진 기간 안에 직접 사용했는가(임대하거나 다른 용도로 쓰면 false): true | false | null",
      "justifiable_reason": "정해진 기간 안에 직접 사용하지 못한 데 정당한 사유가 있는가: true | false | null",
      "merger_exception": "합병·분할 등으로 대도시에서 5년 이상 된 법인을 승계한 부분이라 중과에서 빠진다고 판단되었는가: true | false | null",
      "holding": "대법원 판단이 '중과 적법'이면 'heavy', '중과 불가'면 'not_heavy', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_metro' | 'no_trigger'(설립·설치·전입 불인정) | 'not_related'(그에 따른 취득 아님) | 'after_5y' | 'excluded_industry' | 'not_direct_use' | 'justifiable' | 'merger' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜는 판결문에 적힌 것만.
- 한 판결에 여러 부동산·여러 처분이 있고 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
