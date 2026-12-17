# 판례 구조화 추출 지침 (가산세의 종류와 요건: 국세기본법 제47조~제47조의5, 구 개별세법의 신고·납부 가산세)

목적: 대법원 판결을 읽고 '부과된 가산세(무신고·과소신고·납부불성실 등, 특히 부정행위로 인한 중가산세)가 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
가산세 감면의 '정당한 사유'(국세기본법 제48조)만 다룬 쟁점, 본세의 적법성만 다룬 쟁점은 kind 'other'.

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
      "kind": "'penalty'(가산세 부과의 적법 여부) | 'other'",
      "event_date": "법정신고기한(또는 납세의무 성립일) YYYY-MM-DD 또는 null",
      "penalty_type": "'no_return'(무신고) | 'under_return'(과소신고·초과환급신고) | 'late_payment'(납부불성실·납부지연) | 'withholding'(원천징수납부 불성실) | 'other' | null",
      "heavy_rate": "부정행위(사기 기타 부정한 행위)를 이유로 한 중과세율(예: 40%) 가산세인가: true | false | null",
      "fraud": "법원이 부정행위(이중장부, 허위 증빙, 은닉 등 적극적 행위로 조세 부과·징수를 불가능·현저히 곤란하게 함)를 인정했는가: true | false | null",
      "duty_breached": "신고·납부 의무를 실제로 위반했는가(신고·납부를 하지 않았거나 적게 했는가): true | false | null",
      "separate_notice": "가산세의 종류·세액 산출근거를 납세고지서에 따로 적었는가(고지 하자가 쟁점일 때만): true | false | null",
      "holding": "대법원 판단이 '가산세 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'fraud' | 'no_fraud' | 'duty_breached' | 'no_breach' | 'notice_defect' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 세목·기간·가산세의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
