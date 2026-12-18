# 판례 구조화 추출 지침 (증여세 과세대상·증여의 범위: 상속세 및 증여세법 제2조·제4조, 구 상속세법 제29조의2 등)

목적: 대법원 판결을 읽고 '그 거래·이익이 증여세 과세대상(증여)에 해당하여 증여세 부과처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
증여 해당 여부와 무관한 쟁점(가액 평가만, 절차, 제척기간 등)은 kind 'other'. 명의신탁 증여의제(제45조의2)만 다룬 쟁점도 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세 및 증여세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'gift'(증여세 과세대상·증여 해당 여부가 결론을 좌우) | 'other'",
      "event_date": "증여일(거래일·이익 발생일) YYYY-MM-DD 또는 null",
      "gratuitous": "타인에게 무상으로(또는 현저히 낮은 대가로) 재산·이익을 이전하거나 타인의 재산가치를 증가시켰는가(경제적 실질): true | false | null",
      "civil_gift": "민법상 증여 계약(당사자 간 무상 증여 합의)에 해당하는가: true | false | null",
      "specific_rule": "개별 증여의제·증여예시 규정(저가양수·고가양도, 채무면제, 합병·증자·감자에 따른 이익, 전환사채, 특수관계법인 거래 등)이 그 거래 유형을 정하고 있는가: true | false | null",
      "specific_met": "specific_rule이 true일 때 그 규정의 과세요건(특수관계, 비율·금액 기준 등)을 충족하는가: true | false | null",
      "excluded": "법이 과세대상에서 제외하거나 비과세·다른 세목(소득세 등)이 우선하는 경우인가: true | false | null",
      "holding": "대법원 판단이 '증여세 부과처분 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'gift' | 'not_gratuitous' | 'not_civil_gift' | 'specific_not_met' | 'excluded' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지, 개별 규정이 과세 범위를 한정한다고 보았는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 거래·처분의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
