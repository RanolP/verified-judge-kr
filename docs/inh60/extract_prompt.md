# 판례 구조화 추출 지침 (상속·증여재산 평가: 상속세 및 증여세법 제60조·제61조, 구 상속세법 제9조, 각 시행령)

목적: 대법원 판결을 읽고 '과세관청이 상속·증여재산을 평가한 방법(시가 또는 보충적 평가방법)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
평가 방법이 아닌 쟁점(과세대상 여부, 공제, 납세의무자 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'valuation'(평가 방법의 적법 여부) | 'other'",
      "event_date": "평가기준일(상속개시일·증여일) YYYY-MM-DD 또는 null",
      "asset": "'land' | 'building' | 'listed_stock'(상장·코스닥 주식) | 'unlisted_stock'(비상장주식) | 'other' | null",
      "method_used": "과세관청이 쓴 방법: 'sale'(해당 재산 또는 유사재산의 매매가액) | 'appraisal'(감정가액) | 'auction'(수용·경매·공매가액) | 'supplementary'(보충적 평가방법: 공시지가·기준시가·순손익가치 등) | 'other' | null",
      "evidence_in_period": "그 시가 근거(매매·감정·경매 등)가 법령이 정한 평가기간(평가기준일 전후 일정 기간) 안에 있는가: true | false | null",
      "arms_length": "그 거래가 일반적·정상적 거래(특수관계인 거래·급매 등 아님)로 객관적 교환가치를 반영하는가: true | false | null",
      "comparable": "유사재산 매매사례라면 해당 재산과 면적·위치·용도 등이 동일·유사한가(유사재산일 때만): true | false | null",
      "market_value_exists": "법원이 보기에 시가로 인정할 객관적 가액이 존재하는가(보충적 평가의 적법성을 따질 때 핵심): true | false | null",
      "supplementary_ok": "보충적 평가방법을 법령에 맞게 적용했는가(산식·기준시가 적용 등이 쟁점일 때만): true | false | null",
      "holding": "대법원 판단이 '평가 적법'이면 'lawful', '평가 위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'market_value' | 'no_market_value' | 'out_of_period' | 'not_arms_length' | 'not_comparable' | 'supplementary_error' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 재산의 결론이 다르면 쟁점을 나눈다.
- 납세자가 다른 평가액(예: 매매가액)을 주장하고 과세관청이 보충적 평가를 한 경우, method_used는 과세관청 방법('supplementary')이고 market_value_exists에 납세자 주장 가액이 시가로 인정되는지를 적는다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
