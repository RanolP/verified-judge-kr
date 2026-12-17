# 판례 구조화 추출 지침 (원천징수의무: 소득세법 제127조·제128조, 법인세법 제73조·제98조, 구법 대응 조문)

목적: 대법원 판결을 읽고 '원천징수의무자에 대한 원천징수세액 징수처분(또는 원천징수의무의 존부)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
원천징수와 무관한 쟁점, 원천납세의무자의 경정청구만 다룬 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 소득세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'withholding'(원천징수의무·징수처분의 적법 여부) | 'other'",
      "event_date": "소득 지급일(또는 지급 의제일·소득금액변동통지 수령일) YYYY-MM-DD 또는 null",
      "income_type": "'interest' | 'dividend' | 'employment' | 'business'(원천징수 대상 사업소득) | 'other_income' | 'retirement' | 'deemed'(소득처분에 따른 인정소득) | 'foreign'(외국법인·비거주자의 국내원천소득) | 'other' | null",
      "subject_income": "지급한 소득이 법령상 원천징수 대상 소득인가: true | false | null",
      "is_payer": "원고가 그 소득을 지급하는 자(원천징수의무자)인가(지급의 주체·대리·위임 등이 쟁점일 때): true | false | null",
      "paid": "소득을 실제로 지급했거나 법령상 지급한 것으로 보는가(지급 의제, 소득금액변동통지 수령 포함): true | false | null",
      "beneficial_owner_ok": "외국법인 소득이면 실질귀속자를 기준으로 원천징수했는가 / 조세조약상 제한세율 적용 요건을 갖추었는가(해당할 때만): true | false | null",
      "holding": "대법원 판단이 '징수처분(원천징수의무) 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'subject' | 'not_subject' | 'not_payer' | 'not_paid' | 'beneficial_owner' | 'treaty' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 소득·기간의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
