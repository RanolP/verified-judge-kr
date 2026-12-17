# 판례 구조화 추출 지침 (국세기본법 제45조의2 경정 등의 청구)

목적: 대법원 판결을 읽고 경정청구(통상의 경정청구, 후발적 사유에 의한 경정청구) 요건 판단만 JSON으로 구조화한다. Lean 4 형식화 모델(청구 적격, 청구기간 계산, 후발적 사유 해당 여부 → 경정청구 적법·부적법)의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세기본법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "is_45_2_main_issue": true,
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "claim_type": "'ordinary'(제1항 통상의 경정청구) | 'subsequent'(제2항 후발적 사유) | 'withholding'(원천징수분 경정청구) | 'other'",
      "tax_type": "세목",
      "claimant_kind": "'신고납세자' | '부과처분 받은 자' | '원천징수의무자' | '원천납세의무자' | '기타'",
      "filed_return": "과세표준신고서를 법정신고기한 안에 냈는가: true | false | null",
      "filing_due_date": "법정신고기한 YYYY-MM-DD 또는 null",
      "claim_date": "경정청구일 YYYY-MM-DD 또는 null",
      "deadline_years_applied": "법원이 적용한 통상 청구기간(년) 또는 null",
      "subsequent_event": "후발적 사유 내용(판결, 계약 해제, 상호합의 등) 요약 또는 null",
      "subsequent_event_kind": "'judgment'(거래·행위에 관한 판결) | 'contract_rescission'(해제·취소) | 'mutual_agreement' | 'other_decree'(시행령 사유) | 'not_subsequent' | null",
      "event_date": "후발적 사유가 생긴 날(안 날) YYYY-MM-DD 또는 null",
      "subsequent_window_months": "법원이 적용한 후발적 청구기간(개월) 또는 null",
      "assessed_before": "경정청구 대상 세액이 과세관청의 부과처분(결정·경정)으로 확정되었는가: true | false | null",
      "eligible": "청구 적격(청구할 수 있는 사람·대상) 판단: true | false | null",
      "eligible_note": "또는 null",
      "timely": "청구기간 준수 판단: true | false | null",
      "holding": "대법원 판단이 '경정청구가 적법(또는 거부처분 위법)' 방향이면 'allowed', '부적법(거부처분 적법)'이면 'denied', 경정청구 요건이 아닌 다른 점(실체 세액 계산, 다른 조문)이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_eligible' | 'late' | 'not_subsequent' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 경정청구 요건과 무관한 쟁점은 넣지 않는다.
- 날짜는 판결문에 적힌 것만. 계산해 넣었으면 note에 그렇다고 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
