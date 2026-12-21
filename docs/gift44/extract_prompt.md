# 판례 구조화 추출 지침 (증여추정: 상속세 및 증여세법 제44조·제45조, 구 상속세법 제34조·제34조의6)

목적: 대법원 판결을 읽고 '배우자·직계존비속에게 양도한 재산의 증여추정(제44조, 구 상속세법 제34조) 또는 재산취득자금·채무상환자금의 증여추정(제45조, 구 상속세법 제34조의6, 그 조문이 생기기 전의 같은 내용의 경험칙상 추정)에 근거한 증여세 처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.
증여추정과 무관한 쟁점(명의신탁 증여의제, 재산 평가, 처분사유 추가·변경, 납세고지, 일반적인 증여 사실인정 등)은 kind 'other'로 두고 사실 필드는 모두 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD(선고일)", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "판결이 증여추정 쟁점에 적용한 법의 표기 그대로: '구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것)' 등. 없으면 null",
    "law_promulgation_no": "위 표기의 '법률 제N호로 개정되기 전' 의 N(숫자). 여러 법을 대비해 설명하는 판결이면 그 사건에 실제 적용된 법의 것. 없으면 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'transfer44'(배우자·직계존비속에게 양도한 재산의 증여추정·증여의제가 결론을 좌우) | 'fund45'(재산취득자금 또는 채무상환자금의 증여추정이 결론을 좌우) | 'other'",
      "event_date": "증여로 추정되는 날 YYYY-MM-DD. transfer44는 배우자등에게 양도(소유권이전등기 등)한 날, fund45는 재산 취득일 또는 채무 상환일. 판결문에 날짜가 없으면 null(연도만 있으면 null)",
      "assessment_date": "증여세 부과처분일 YYYY-MM-DD 또는 null",
      "basis": "과세관청이 처분의 근거로 삼은 추정: 'spouse_transfer'(양도자가 배우자·직계존비속에게 양도했다는 이유) | 'via_related'(특수관계인에게 양도한 재산을 그 사람이 당초 양도자의 배우자·직계존비속에게 다시 양도했다는 이유) | 'acquisition_fund'(재산 취득자금을 증여받았다는 추정) | 'debt_repayment'(채무 상환자금을 증여받았다는 추정) | null",

      "transferee_is_spouse_or_lineal": "[transfer44] 재산을 넘겨받은 사람이 양도자(via_related이면 당초 양도자)의 배우자 또는 직계존속·직계비속인가: true | false | null",
      "intermediary_related": "[via_related] 중간에서 양수했다가 다시 양도한 사람이 당초 양도자의 특수관계인(친족 등)으로 인정되었는가: true | false | null",
      "first_transfer_date": "[via_related] 당초 양도자가 그 중간 양수자에게 양도한 날 YYYY-MM-DD 또는 null",
      "income_tax_sum": "[via_related] 당초 양도자와 중간 양수자가 그 양도로 부담한 소득세 결정세액의 합계(원, 정수) 또는 null",
      "presumed_gift_tax": "[via_related] 증여로 추정할 경우의 증여세액(원, 정수) 또는 null",
      "disposal_mode": "[transfer44] 재산이 배우자등에게 넘어간 방식: 'auction'(법원 경매절차) | 'bankruptcy'(파산선고에 따른 처분) | 'public_sale'(국세징수법 공매) | 'exchange_market'(증권거래소·유가증권시장 장내 매매) | 'kosdaq_market'(협회중개시장·코스닥시장 장내 매매) | 'ats'(다자간매매체결회사) | 'off_hours'(시간외시장·시간외 대량매매) | 'ordinary'(당사자 사이의 매매·교환 등 그 밖의 거래) | null",
      "registered_exchange": "[transfer44] 등기·등록이 필요한 재산끼리 서로 교환한 거래인가: true | false | null",
      "consideration_proven": "[transfer44] 양수인이 대가를 실제로 지급한 사실(신고·과세받은 소득, 상속·수증재산, 자기 재산 처분대금 등으로 지급)이 입증되었다고 법원이 인정했는가. 인정 true, 대가 지급이 없거나 입증되지 않았다고 판단 false, 판단 없음 null. (처분이 적법한지의 결론이 아니라 대가 지급 사실의 인정 여부만 적는다)",
      "transfer_void": "[transfer44] 배우자등 앞으로 재산을 넘긴 원인행위(매매·증여 등)가 처음부터 존재하지 않거나 무효라고 법원이 판단했는가: true | false | null. 명의만 넘어갔다는 주장이 배척되었으면 false",

      "fund_amount": "[fund45] 문제 된 취득재산의 가액(취득자금) 또는 채무 상환금액(원, 정수) 또는 null",
      "proven_amount": "[fund45] 그중 출처가 입증되었다고 법원이 인정한 금액의 합계(원, 정수). 법원이 금액으로 특정한 경우에만. 아니면 null",
      "ten_year_total": "[fund45] 취득일·상환일 전 10년 동안의 재산취득자금·채무상환자금 합계가 판결문에 있으면 그 금액(원), 없으면 null",
      "source_explained": "[fund45] 문제 된 자금의 출처(자기 소득·재산, 차용, 대출 등)가 전부 소명·입증되었다고 법원이 인정했는가. 인정 true, 납세자의 출처 주장(차용 등)을 배척했거나 출처를 대지 못했다고 판단 false, 그 점을 판단하지 않았으면 null",
      "own_means": "[fund45] 재산 취득자(채무자)에게 취득(상환) 당시 일정한 직업·소득이나 상당한 재력이 있었다고 인정되었는가. 있었다 true, 직업·소득·재산이 없거나 미미했다 false, 언급 없음 null",
      "donor_wealth": "[fund45] 취득자의 직계존속·배우자 등(증여자로 지목된 사람)에게 그 자금을 증여할 만한 재력이 있었다고 인정(증명)되었는가. 인정 true, 그런 재력이 없거나 증명되지 않았다고 판단 false, 원심이 심리하지 않았거나 판결문에 판단이 없으면 null",

      "holding": "대법원 판단이 '증여추정에 따른 증여세 처분 적법'이면 'lawful', '위법'이면 'unlawful', 추정 요건을 더 심리해야 한다며 결론을 내리지 않았으면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원이 밝힌 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'presumption_applies' | 'excluded_by_statute' | 'consideration_proven' | 'transfer_void' | 'source_explained' | 'own_means' | 'donor_wealth_not_proven' | 'below_threshold' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결 핵심 문장 1~2개 그대로 인용(최대 400자) 또는 null"
}
```

주의:
- `basis`·`assessment_date`는 처분의 내용(과세관청이 무엇을 근거로 과세했는가)이고, 나머지 사실 필드는 법원이 인정한 거래 사실·하위 요건이다. 둘을 섞지 않는다. 과세관청의 주장일 뿐 법원이 인정하지 않은 사실은 적지 않는다.
- `[transfer44]` 필드는 kind가 transfer44일 때만, `[fund45]` 필드는 fund45일 때만 채우고 나머지는 null. `[via_related]` 필드는 basis가 via_related일 때만.
- `transferee_is_spouse_or_lineal`은 넘겨받은 사람과 양도자의 가족관계만 본다. 그 이전이 유효한지, 대가가 있었는지는 다른 필드다.
- `source_explained`와 `own_means`는 다르다. 앞의 것은 "이 자금이 어디서 났는지 밝혀졌는가", 뒤의 것은 "취득자에게 평소 직업·소득·재산이 있었는가"다. `donor_wealth`는 취득자가 아니라 증여자 쪽의 재력이다.
- 여러 재산·여러 자금의 결론이 다르면 쟁점을 나눈다.
- 구 상속세법(1996. 12. 31. 이전 증여분) 사건도 같은 필드로 적는다. 그 법이 "증여한 것으로 본다"(의제)고 한 경우에도 kind는 같다.
- 증여추정 규정이 참조조문에만 있고 판결 이유가 그 추정의 적용 여부를 판단하지 않았으면 kind 'other'.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
