# 판례 구조화 추출 지침 (실질과세: 국세기본법 제14조, 구 국세기본법 제14조, 개별세법의 실질과세 규정)

목적: 대법원 판결을 읽고 '실질과세 원칙(귀속·거래내용·우회/다단계 거래 재구성)에 따른 과세(또는 형식에 따른 과세)가 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
실질과세와 무관한 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세기본법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'substance'(실질과세 원칙 적용 여부가 결론을 좌우) | 'other'",
      "event_date": "과세대상 거래일 또는 과세기간 말 YYYY-MM-DD 또는 null",
      "type": "'attribution'(명의자와 실질귀속자가 다름: 누가 납세의무자인가) | 'content'(거래의 명칭·형식과 실질 내용이 다름) | 'multistep'(제3자 경유·여러 단계 거래를 하나의 거래로 재구성) | null",
      "authority_by_substance": "과세관청이 형식과 다른 실질에 따라 과세했는가(true) / 형식(명의·외관)에 따라 과세하고 납세자가 실질을 주장하는가(false)",
      "gap": "법원이 인정한 사실상 형식과 실질이 괴리되는가(명의 위장, 가장행위, 경제적 실질 없는 거래 등): true | false | null",
      "avoidance": "그 형식을 취한 것이 조세회피 목적(부당한 조세 감소)에서 비롯되었는가: true | false | null",
      "specific_rule": "개별 세법에 그 재구성을 허용하는 특별 규정이 있거나, 국세기본법 제14조 제3항(2007. 12. 31. 신설) 적용 대상인가: true | false | null",
      "holding": "대법원 판단이 '과세처분 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'substance' | 'form_respected' | 'no_gap' | 'no_avoidance' | 'no_legal_basis' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 처분·쟁점의 결론이 다르면 쟁점을 나눈다.
- authority_by_substance는 처분의 구조로 판단한다. 예: 명의수탁자가 아닌 실질귀속자에게 과세 → true. 명의자에게 과세했는데 원고(명의자)가 자기는 명의만 빌려줬다고 다툼 → false.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
