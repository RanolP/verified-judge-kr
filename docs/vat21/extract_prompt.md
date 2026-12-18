# 판례 구조화 추출 지침 (부가가치세 영세율: 구 부가가치세법 제11조, 2013. 7. 1. 이후 부가가치세법 제21조~제25조, 조세특례제한법 제105조, 각 시행령)

목적: 대법원 판결을 읽고 '문제된 재화·용역의 공급에 영세율(0%)이 적용되는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
공급시기·과세표준·매입세액·세금계산서만 다룬 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 부가가치세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'zero_rate'(영세율 적용 여부) | 'other'",
      "event_date": "공급일 또는 과세기간 말 YYYY-MM-DD 또는 null",
      "category": "'export_goods'(재화 수출: 직수출·내국신용장·구매확인서 등) | 'overseas_service'(국외 제공 용역) | 'shipping'(선박·항공기 외국항행 용역) | 'fx_earning'(외화 획득 재화·용역: 국내 비거주자·외국법인에 공급 등) | 'special'(조특법 등 특례) | 'other' | null",
      "goods_left_country": "재화가 실제로 국외로 반출(수출)되었는가 또는 그와 같이 보는 요건(내국신용장·구매확인서 등)을 갖추었는가: true | false | null",
      "foreign_recipient": "공급받는 자가 비거주자·외국법인(국내사업장 없음 또는 국내사업장과 무관)인가: true | false | null",
      "paid_in_fx": "대가를 외화로(외국환은행을 통해) 받았는가: true | false | null",
      "decree_listed": "시행령이 정한 외화 획득 사업·용역 목록에 해당하는가: true | false | null",
      "service_abroad": "용역이 국외에서 제공되었는가: true | false | null",
      "documents_ok": "영세율 첨부서류·증빙 요건을 갖추었는가(요건 여부가 쟁점일 때만): true | false | null",
      "holding": "대법원 판단이 '영세율 적용'이면 'zero', '영세율 부적용(일반 과세)'이면 'not_zero', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'export' | 'not_exported' | 'domestic_recipient' | 'not_fx' | 'not_listed' | 'abroad' | 'documents' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 거래·기간의 결론이 다르면 쟁점을 나눈다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
