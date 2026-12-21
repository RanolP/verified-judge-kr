# 판례 구조화 추출 지침 (법인의 자산 취득가액: 법인세법 제41조, 시행령 제72조. 구 법인세법 제17조, 구 시행령 제37조)

목적: 대법원 판결을 읽고 '법인이 취득한 자산의 취득가액에 관한 과세관청의 산정(이를 전제로 한 부과처분·경정거부처분)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

대상 쟁점(kind 'cost'): 법인이 매입·제작·현물출자·합병·분할·교환·증여 등으로 취득한 자산의 취득가액을 무엇을 기준으로, 어떤 항목을 넣고 빼서, 어떻게 안분해 정하는가.
취득가액이 그대로 익금(자산수증익, 교환으로 양도한 자산의 양도금액 = 교환으로 취득한 자산의 가액)이나 손금·공제액(양도한 자산의 원가, 감가상각 기초가액, 청산소득의 합병대가 가산액)을 정하는 경우를 포함한다.

대상이 아닌 쟁점(kind 'other'): 가산세(1998년까지의 구 법인세법 제41조는 가산세 조문이다), 손익의 귀속시기, 부당행위계산 부인 자체, 감가상각 내용연수, 자산의 평가손익, 소득처분, 절차, 다른 세목(부가가치세·증권거래세 등)의 과세표준, 어느 시행령을 적용할지만 정한 판단.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "판결문의 '구 법인세법(… 개정되기 전의 것)' 문자열(판결문 그대로) 또는 null",
    "law_before_date": "그 표기에 적힌 개정 공포일 YYYY-MM-DD 또는 null",
    "decree_explicit": "취득가액 조문(시행령 제72조, 구 시행령 제37조)에 붙은 '구 법인세법 시행령(… 개정되기 전의 것)' 문자열(판결문 그대로) 또는 null",
    "decree_before_date": "그 표기에 적힌 개정 공포일 YYYY-MM-DD 또는 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'cost' | 'other'",
      "event_date": "그 자산의 취득일(판결이 인정한 취득시기: 매매 잔금·인도일, 합병등기일, 교환 자산의 처분권 취득일, 증여계약·수증일 등) YYYY-MM-DD 또는 null. 선고일·처분일·양도일을 적지 않는다.",
      "disposal_date": "그 자산을 양도한 날 YYYY-MM-DD 또는 null(특별부가세 사건에서만 쓰인다)",
      "method": "자산을 취득한 방법. 'purchase'(타인에게서 매입: 장기할부·국적취득조건부 용선·영업양수 포함) | 'self_made'(자기가 제조·생산·건설·개발) | 'in_kind_asset'(현물출자·합병·분할로 법인이 넘겨받은 자산. 재건축조합이 조합원에게서 출자받은 토지 포함) | 'in_kind_share'(현물출자·물적분할의 대가로 출자자가 취득한 주식) | 'merger_share'(합병·분할(물적분할 제외)로 피합병법인 등의 주주가 종전 주식에 갈음해 취득한 주식) | 'debt_swap'(채무의 출자전환으로 채권자가 취득한 주식) | 'other'(교환, 포괄적 주식교환, 증여·무상취득, 대물변제, 임대료 등 대가로 넘겨받는 자산 등 그 밖의 방법) | null",
      "surtax": "특별부가세(토지 등 양도차익에 대한 법인세)의 과세표준 계산에서 양도가액에서 공제할 취득가액이 쟁점인가: true | false | null",
      "tax_basis": "과세관청이 그 자산의 취득가액(또는 그것으로 정해지는 익금·양도금액)으로 삼은 기준. 과세관청(피고)의 처분·주장을 적는다. 법원이 옳다고 본 기준을 적지 않는다. 'price'(실제 매입가액·제작원가) | 'fmv_acquired'(취득한 자산의 시가라고 본 가액: 감정가액, 거래가격, 약정가격, 시세 등) | 'fmv_given'(대가로 내준 자산의 시가) | 'book_given'(대가로 내준 자산·사업·채권의 장부가액) | 'prior_book'(합병·분할 전부터 가지고 있던 종전 주식의 장부가액·취득가액을 그대로 이어받음. 의제배당 등 가산 여부는 item으로) | 'book_recorded'(취득한 법인이 장부에 계상한 출자가액·승계가액) | 'transferor_book'(피합병법인·분할법인·출자자의 장부가액) | 'counterparty_cost'(상대방이 들인 원가·신축원가) | 'other' | null(기준 자체에는 다툼이 없고 항목·안분만 다툼)",
      "valued_at": "tax_basis가 시가일 때 과세관청이 시가를 잰 기준일 YYYY-MM-DD(판결문에 드러난 경우만) 또는 null",
      "fmv_shown": "취득 당시의 시가가 기준이 되는 쟁점에서, 과세관청이 쓴 가액이 '취득한 자산의 취득 당시 시가'로 인정되었는가. true(법원이 시가로 인정했거나 시가라는 점에 다툼이 없다) | false(법원이 시가가 아니라고 했거나, 과세관청이 시가임을 증명하지 못했다고 했거나, 시가와 다른 가액임을 전제로 판단했다) | null(법원이 인정도 부정도 하지 않고 심리하도록 남겼다. 또는 시가가 기준이 아닌 쟁점)",
      "qualified": "적격합병·적격분할·적격현물출자(양도손익 과세이연 요건) 또는 출자전환 채권 장부가액 승계 요건을 갖추었다고 인정되는가: true | false | null",
      "book_exceeds_fmv": "method가 in_kind_asset일 때 장부에 계상한 출자가액·승계가액이 시가를 초과하는가: true | false | null",
      "allocation": "하나의 거래로 일괄취득한 자산의 취득가액을 부분별로 나누는 것이 쟁점일 때 과세관청의 안분 방법. 'value'(취득 당시 또는 가까운 시점의 시가·감정가액 비율) | 'uniform'(법원이 부분별 가치 차이가 있다고 보는데도 이를 반영하지 않은 면적비율·기준시가 등 일률 안분) | 'other' | null",
      "land_building": "allocation이 있을 때, 일괄취득한 것이 토지와 그 지상 건물·구축물이고 그 둘 사이의 가액 구분이 쟁점인가: true | false | null",
      "item": "특정 지출·금액을 취득가액에 넣을지가 쟁점일 때 그 항목. 'cost'(매입가액·제작원가 그 자체라고 주장된 지출) | 'incidental'(취득세·수수료·분담금 등 취득에 든 부대비용이라고 주장된 지출) | 'installment_interest'(장기할부조건 매입의 약정 할부이자·현재가치할인차금) | 'construction_interest'(자산의 매입·건설에 쓴 차입금의 이자) | 'deemed_dividend'(합병·분할로 취득한 주식에 대한 의제배당소득금액) | 'excess_over_fmv'(시가보다 높게 매입한 경우의 시가초과액) | 'capex'(자본적 지출) | null",
      "tax_included": "과세관청이 그 항목을 자산의 취득가액에 포함했는가. true(자산의 원가로 보았다: 당기 손금을 부인했거나 양도 때 공제를 인정했다) | false(취득가액에서 뺐다: 자산성을 부인했거나 공제·가산을 인정하지 않았다) | null",
      "asset_exists": "item이 있을 때, 그 지출로 법인이 취득한 자산이 실제로 있다고 인정되는가. false = 가공자산이거나 자산(권리)을 끝내 취득하지 못했다. true | false | null",
      "for_acquisition": "item이 incidental·construction_interest일 때, 그 지출이 해당 자산의 취득(매입·건설)을 위해 든 것(그 자산에 쓰인 차입금의 이자)이라고 인정되는가: true | false | null(판결이 심리하도록 남김)",
      "pv_discount_booked": "item이 installment_interest일 때, 법인이 기업회계기준에 따라 채무를 현재가치로 평가해 현재가치할인차금을 계상하였는가: true | false | null",
      "inventory": "item이 construction_interest일 때 해당 자산이 재고자산(판매 목적 토지 등)인가. 사업용 고정자산이면 false: true | false | null",
      "related_party": "item이 excess_over_fmv일 때 매도인이 법인의 특수관계인인가: true | false | null",
      "cost_role": "'income'(그 가액이 클수록 법인의 익금이 커진다: 자산수증익, 교환 양도금액 등) | 'deduction'(그 가액이 클수록 손금·공제가 커진다: 양도원가, 상각 기초가액, 취득가액 가산 등) | null",
      "tax_value": "과세관청이 적용한 가액(정수, 원 또는 판결문이 쓴 단위. 예: ㎡당 단가) 또는 null",
      "proper_value": "법원이 정당한 방법으로 산정된다고 인정한 가액(tax_value와 같은 단위의 정수). 법원이 구체적 금액을 인정한 경우만. 없으면 null",
      "holding": "대법원 판단이 '과세관청의 취득가액 산정(처분)이 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰되, 대법원이 사실 심리를 원심에 남겨 결론을 정하지 않았으면 'undetermined'로 쓰고 note에 적는다.",
      "holding_reason": "'statutory_basis' | 'fmv_required' | 'fmv_not_proven' | 'fmv_not_examined' | 'fmv_supplementary' | 'valuation_date' | 'book_value' | 'carry_over' | 'item_include' | 'item_exclude' | 'no_asset' | 'allocation' | 'needs_fact_finding' | 'other'",
      "holding_note": "판단 요약 2~4문장. 과세관청이 무엇을 근거로 어떻게 산정했는지, 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결문(판결요지 또는 이유)의 핵심 문장 1~2개를 글자 그대로 인용(최대 400자) 또는 null"
}
```

주의:
- 처분의 내용과 거래 사실을 구분한다. `tax_basis`, `valued_at`, `allocation`, `tax_included`, `tax_value`는 과세관청이 한 일이고, `method`, `event_date`, `asset_exists`, `for_acquisition`, `pv_discount_booked`, `inventory`, `related_party`, `qualified`, `book_exceeds_fmv`는 거래 사실에 대한 법원의 인정이다.
- 납세자가 경정청구를 하고 과세관청이 거부한 사건에서는 과세관청이 유지한 당초 신고 내용을 과세관청의 산정으로 본다.
- `tax_basis`의 'prior_book'은 "합병 전부터 가지고 있던 주식의 장부가액을 이어받는다"는 뜻이다. 교환으로 내준 다른 자산의 장부가액은 'book_given', 취득한 법인의 장부 계상액은 'book_recorded'다. 이름이 비슷하니 누구의 어떤 자산 장부인지로 고른다.
- 특수관계인에게서 시가보다 높게 매입한 사건은 `method: purchase`, `item: excess_over_fmv`로 적고 `tax_basis`에 시가를 적지 않는다.
- 한 판결에 자산·항목별로 결론이 다르면 쟁점을 나눈다. 자산의 취득가액과 무관한 쟁점은 kind 'other'로 한 줄씩만 적는다(사실 필드는 null).
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 판결문에 없는 것을 추측해 채우지 않는다.
- 1999년 전 구법 사건(구 법인세법 제17조, 구 시행령 제37조의 '정상가액')도 같은 필드로 적는다. '정상가액'은 시가로 본다.
- `quote`, `law_explicit`, `decree_explicit`는 판결문에 있는 문자열 그대로여야 한다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
