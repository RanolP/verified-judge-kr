# 판례 구조화 추출 지침 (금품 청산: 근로기준법 제36조·구 근로기준법(1953년법) 제30조, 근로자퇴직급여 보장법 제9조, 반의사불벌 근로기준법 제109조②·구 제112조②, 퇴직급여법 제44조)

목적: 대법원 형사 판결을 읽고 '퇴직(사망) 근로자에게 14일 이내 임금·퇴직금 등을 지급하지 않은 죄(금품청산 위반)가 성립하고 처벌할 수 있는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
금품청산과 무관한 쟁점(임금 정기지급(구 제36조·현 제43조)만의 위반, 해고, 근로시간, 사기 등 다른 죄, 양형)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'wage_settlement'(근로기준법 금품청산 위반: 임금·보상금 등) | 'severance'(퇴직금 미지급: 퇴직급여법 제9조 또는 근로기준법 금품청산으로 기소된 퇴직금) | 'other'",
      "event_date": "퇴직(사망)일 또는 지급사유 발생일 YYYY-MM-DD 또는 null(연·월만 있으면 1일, note에 '추정')",
      "employee": "피해자가 근로기준법상 근로자인가(근로자성): true | false | null",
      "employer": "피고인이 지급 의무를 지는 사용자(대표자·사업경영담당자 등)인가: true | false | null",
      "retired": "근로자가 퇴직 또는 사망했는가: true | false | null",
      "demanded": "권리자가 청산을 요구했는가(1980. 12. 31. 전 구법은 요구 후 14일 기준): true | false | null",
      "unpaid": "지급사유 발생일(구법은 청산 요구일)부터 14일 이내에 지급하지 않은 금품이 있는가(그 금품이 임금·퇴직금 등에 해당하는가 포함): true | false | null",
      "extension": "당사자 사이 합의로 지급기일을 연장했는가: true | false | null",
      "dispute_ground": "임금·퇴직금 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있어 미지급에 상당한 이유(고의 부정)가 있었는가: true | false | null",
      "unavoidable": "사용자가 모든 성의와 노력을 다했어도 경영 악화 등으로 지급할 수 없었던 불가피한 사정(책임조각)이 있었는가: true | false | null",
      "no_punish_wish": "피해자가 처벌을 원하지 않는다는 의사를 표시(또는 처벌희망 철회)했는가: true | false | null",
      "holding": "대법원 판단이 '죄 성립·처벌 가능(유죄)'이면 'lawful', '불성립 또는 공소기각(무죄·공소기각)'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'established' | 'not_employee' | 'not_employer' | 'paid' | 'not_wage' | 'extension' | 'dispute_ground' | 'unavoidable' | 'no_punish_wish' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 피고인·피해자·공소사실의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
