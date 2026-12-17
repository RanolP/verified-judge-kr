# 판례 구조화 추출 지침 (제2차 납세의무: 국세기본법 제38조~제41조, 특히 제39조 출자자의 제2차 납세의무)

목적: 대법원 판결을 읽고 제2차 납세의무 성립 여부 판단만 JSON으로 구조화한다. Lean 4 형식화 모델의 요건을 보정하고
결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
지정 절차·부과제척기간·징수 절차만 다룬 쟁점, 주된 납세의무 자체의 적법성만 다룬 쟁점은 type 'other'로 넣는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세기본법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "type": "'shareholder'(제39조 출자자) | 'liquidation'(제38조 청산인) | 'corporation'(제40조 법인) | 'business_transferee'(제41조 사업양수인) | 'other'",
      "liability_date": "주된 납세의무 성립일 YYYY-MM-DD 또는 null",
      "corp_listed": "법인이 상장법인(유가증권시장 상장)인가: true | false | null",
      "group_ratio": "납세의무 성립일 현재 과점주주 집단(본인+친족 등 특수관계인)의 지분율(%) 숫자 또는 null",
      "nominal_only": "과세된 사람이 주주명부상 명의만 빌려준 형식상 주주인가(명의신탁·명의도용): true | false | null",
      "actual_control": "과세된 사람(또는 그 집단)이 주주권을 실질적으로 행사하거나 법인 경영을 사실상 지배했는가: true | false | null",
      "group_related": "과세된 사람이 법이 정한 특수관계(친족 등) 범위 안에 있는가: true | false | null",
      "shareholder_at_liability_date": "주된 납세의무 성립일 현재 주주였는가: true | false | null",
      "insufficient_assets": "법인 재산으로 체납액을 충당하기에 부족한가: true | false | null",
      "own_ratio": "과세된 사람 본인 지분율(%) 숫자 또는 null",
      "limited_to_share": "책임을 본인 지분비율 한도로 제한해야 하는지가 쟁점이면 법원 판단 true(제한) | false, 아니면 null",
      "transferee_requirements": "사업양수인 쟁점이면 사업의 포괄 양수 등 요건 충족 판단 true | false, 아니면 null",
      "holding": "대법원 판단이 '제2차 납세의무 성립(지정 적법)'이면 'liable', '불성립'이면 'not_liable', 심리미진으로 사실이 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_majority' | 'nominal' | 'no_control' | 'not_related' | 'not_shareholder_at_date' | 'assets_sufficient' | 'listed' | 'share_limit' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 날짜는 판결문에 적힌 것만. 지분율은 판결문 숫자 그대로(소수점 포함).
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
