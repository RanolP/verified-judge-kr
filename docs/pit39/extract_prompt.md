# 판례 구조화 추출 지침 (총수입금액·필요경비 귀속연도: 소득세법 제39조, 구 소득세법 대응 조문, 시행령 제45조~제50조)

목적: 대법원 판결을 읽고 '문제된 총수입금액·필요경비(또는 소득)를 과세관청이 정한 과세기간(연도)에 귀속시킨 것이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
귀속시기가 아닌 쟁점은 kind 'other'.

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
      "kind": "'timing'(손익 귀속 과세기간의 적법 여부) | 'other'",
      "event_date": "과세관청이 귀속시킨 과세기간 말 YYYY-MM-DD 또는 null",
      "item": "'sale_goods'(상품 판매) | 'real_estate'(부동산 등 양도) | 'service'(용역·건설 도급) | 'interest' | 'rent' | 'loss'(손실·대손·배상) | 'expense'(비용) | 'other' | null",
      "perspective": "아래 rights_fixed·statutory_timing·accounting_ok가 가리키는 과세기간: 'authority_year'(과세관청이 총수입금액·필요경비을 귀속시킨 과세기간) | 'claimed_year'(과세관청이 귀속을 부인한, 납세자가 주장한 과세기간: 필요경비 불산입·익금 귀속 부인 사안)",
      "rights_fixed": "perspective가 가리키는 과세기간에 그 권리·의무가 확정되었는가(권리의무확정주의): true | false | null",
      "statutory_timing": "perspective가 가리키는 과세기간가 시행령이 정한 귀속시기 규정(인도일, 대금청산일·등기일·사용수익일 중 빠른 날, 작업진행률, 약정 이자 지급일 등)에 맞는가: true | false | null",
      "accounting_ok": "기업회계기준·관행에 따른 회계처리를 존중할 사안인가(소득세법 제39조 제5항 등, 쟁점일 때만): true | false | null",
      "later_event": "후발적 사유(계약 해제, 대손 확정, 판결 등)로 귀속이 바뀌는가가 쟁점인가: true | false | null",
      "holding": "대법원 판단이 '과세관청 귀속 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'fixed' | 'not_fixed' | 'statutory' | 'accounting' | 'later_event' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 과세관청이 납세자의 필요경비 산입·귀속 주장을 부인한 사안(예: '그 연도 필요경비이 아니다')은 perspective를 'claimed_year'로 하고 사실 필드는 납세자가 주장한 연도에 대해 쓴다. 과세관청이 특정 연도에 총수입금액·필요경비을 귀속시킨 사안은 'authority_year'.
- 한 판결에 여러 항목·과세기간의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
