# 판례 구조화 추출 지침 (취득세 납세의무: 구 지방세법 제105조, 2011. 1. 1. 이후 지방세법 제7조)

목적: 대법원 판결을 읽고 취득세 납세의무 성립 여부 판단만 JSON으로 구조화한다. 두 갈래를 다룬다.
(A) 부동산 등의 취득(사실상 취득, 취득시기, 계약 해제, 명의신탁)
(B) 과점주주 간주취득(법인의 주식 취득으로 과점주주가 되거나 지분율이 늘어난 경우 법인 소유 부동산 등을 취득한 것으로 봄)
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
취득세 세율·과세표준·감면·중과만 다룬 쟁점은 넣지 않는다(holding 'other'로 넣거나 생략).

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
      "branch": "'A'(취득) | 'B'(과점주주 간주취득) | 'other'",
      "event_date": "문제된 취득(잔금지급·등기·주식취득) 날짜 YYYY-MM-DD 또는 null",
      "A_acquisition_kind": "'purchase'(유상승계) | 'gift'(무상승계) | 'original'(신축 등 원시취득) | 'trust'(신탁) | 'other' | null",
      "A_price_paid": "잔금 등 대금을 사실상 모두 지급했는가: true | false | null",
      "A_registered": "취득자 명의로 등기·등록했는가: true | false | null",
      "A_contract_rescinded": "계약이 해제(합의해제 포함)되었는가: true | false | null",
      "A_rescinded_before_acquisition": "해제가 취득(잔금지급·등기) 전에 이루어졌는가: true | false | null",
      "A_nominee": "명의신탁 관련이면 'two_party'(2자간) | 'three_party'(3자간·중간생략) | 'contract'(계약명의신탁) | null",
      "A_taxpayer_role": "과세된 사람의 지위: 'buyer' | 'nominee_holder'(명의수탁자) | 'nominee_truster'(명의신탁자) | 'seller' | 'other' | null",
      "A_title_deferred": "법률이 소유권 취득 시점을 따로 정해 대금 지급만으로는 취득이 아니라고 판단되었는가(재개발·재건축 분양처분 고시 전, 담보가등기 청산 전, 환지처분 전 등): true | false | null",
      "A_earlier_acquisition": "과세된 행위(등기 등) 전에 같은 사람이 같은 물건을 이미 사실상 취득하여 납세의무가 그때 성립했다고 판단되었는가: true | false | null",
      "nontaxable": "취득 자체가 비과세(신탁에 의한 형식적 이전, 공유권 분할, 기부채납 등) 대상이라고 판단되었는가: true | false | null",
      "B_ratio_before": "취득 전 과점주주 집단 지분율(%) 숫자 또는 null",
      "B_ratio_after": "취득 후 지분율(%) 숫자 또는 null",
      "B_at_establishment": "법인 설립 시 취득인가: true | false | null",
      "B_actual_control": "명의만이 아니라 주주권을 실질적으로 행사할 수 있는 지위인가(명의신탁·형식적 주주 여부): true | false | null",
      "B_acquisition_act": "과점주주(집단) 측이 주식을 취득하는 행위가 있었는가(법인의 자기주식 취득·소각, 다른 주주의 감자 등으로 지분율만 오른 경우 false): true | false | null",
      "B_property_excluded": "문제된 법인 보유 재산이 간주취득 대상에서 빠진다고 판단되었는가(법인 취득분이 비과세·기부채납 대상, 이미 신탁된 재산 등): true | false | null",
      "B_group_related": "특수관계인 집단의 범위가 쟁점이면 판단 요약, 아니면 null",
      "holding": "대법원 판단이 '취득세 납세의무 성립(과세 적법)'이면 'liable', '불성립'이면 'not_liable', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_acquired'(사실상 취득 없음) | 'rescinded'(취득 전 해제) | 'after_rescission_still'(취득 후 해제라 납세의무 유지) | 'nominee' | 'no_increase'(지분율 증가 없음) | 'establishment' | 'no_control'(실질 지배 없음) | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜는 판결문에 적힌 것만. 지분율은 판결문 숫자를 그대로(소수점 포함).
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
