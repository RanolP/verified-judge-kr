# 판례 구조화 추출 지침 (외국법인·비거주자 국내원천소득: 법인세법 제93조, 소득세법 제119조, 구 법인세법 제55조, 구 소득세법 제134조)

목적: 대법원 판결을 읽고 '외국법인·비거주자가 얻은 소득을 과세관청이 든 소득 구분(호)의 국내원천소득으로 보아 그 납세의무자에게 과세(원천징수 포함)할 수 있는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
국내원천소득 해당 여부와 무관한 쟁점은 kind 'other'로 둔다. 예: 원천징수의무자가 누구인지·원천징수의무의 한계, 세액·소득금액 계산(국내원천소득금액 산식, 환산, 손금), 제한세율의 크기만 다투는 경우, 납세고지 하자, 신의칙·비과세관행, 처분사유 변경, 소득금액변동통지, 부가가치세 대리납부.

같은 조문 번호가 다른 내용이던 시기가 있다(`docs/cit93/versions.md`). 구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제119조는 '서면조사결정'이고, 1996년 이후 소득세법 제134조는 근로소득 원천징수 방법이며, 1999년 이후 법인세법 제55조는 세율이다. 판결이 그런 조문만 다루면 쟁점 전부를 kind 'other'로 둔다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "'구 법인세법(… 개정되기 전의 것)' 등 문자열 또는 null",
    "law_promulgation_no": "숫자 또는 null",
    "amended_before_date": "위 '개정되기 전의 것'의 개정 공포일 YYYY-MM-DD(국내원천소득 조문에 붙은 것) 또는 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'source'(국내원천소득 해당 여부, 조세조약에 따른 과세 가부, 그 소득의 납세의무자인 외국 단체·구성원 판단이 결론을 좌우) | 'other'",
      "event_date": "소득 지급일·양도일 YYYY-MM-DD(여러 번이면 마지막 날) 또는 null",
      "income_category": "과세관청이 든 구분: 'interest'(이자) | 'dividend'(배당) | 'real_estate'(부동산소득) | 'lease'(선박·항공기·장치 등 임대) | 'business'(사업) | 'service'(인적용역) | 'employment'(근로) | 'real_estate_gain'(부동산·부동산주식 등 양도) | 'royalty'(사용료) | 'securities_gain'(유가증권 양도) | 'other_income'(기타소득). 한 쟁점이 여러 구분에 같은 이유·같은 결론이면 null",
      "tax_kind": "처분의 세목: 'corporate'(법인세·원천징수분 법인세) | 'income'(소득세·양도소득세) | null",
      "domestic_payer": "내국법인·거주자·국내사업장이 지급하였는가(국내에서 지급): true | false | null",
      "domestic_asset": "소득을 낳은 자산이 국내에 있는가(주식·유가증권은 내국법인 발행): true | false | null",
      "performed_in_korea": "인적용역·근로·사업이 국내에서 제공·수행되었는가: true | false | null",
      "treaty_deems_domestic": "국외 제공 인적용역을 조세조약이 국내 발생으로 간주하는가: true | false | null",
      "loan_interest": "이자: 지급금이 금전 대차(자금 차입)의 대가인가: true | false | null",
      "royalty_kind": "사용료 대상: 'patent'(특허권·실용신안권·상표권·디자인권 등 등록으로 행사하는 권리) | 'copyright'(저작권 등 그 밖의 권리·자산) | 'knowhow'(산업상·상업상·과학상의 지식·경험에 관한 정보, 노하우) | 'equipment'(산업상·상업상·과학상의 기계·설비·장치) | null",
      "used_in_korea": "사용료: 그 권리·정보·자산이 국내에서 사용되었는가(특허권은 국내 제조·판매 등에 사실상 사용). 법원이 따질 필요 없다고 하여 판단하지 않았으면 null: true | false | null",
      "registered_in_korea": "사용료(patent): 그 권리가 국내에 등록되어 있는가: true | false | null",
      "secret_knowhow": "사용료(knowhow): 제공된 것이 비공개 기술정보(노하우)인가. 범용 상용 소프트웨어 구입, 등록으로 공개된 특허기술이면 false: true | false | null",
      "equipment_lease": "사용료(equipment): 장치 등을 임대하여 지급자가 사용하게 한 것인가. 외국법인이 장치를 운용하면서 용역을 제공한 것이면 false: true | false | null",
      "treaty_use_based": "사용료: 적용되는 조세조약이 사용지를 기준으로 사용료의 원천을 정하는가(한미 조세협약 제6조 제3항 등): true | false | null",
      "share_transfer": "부동산 등 양도소득: 양도 대상이 주식·출자지분인가: true | false | null",
      "real_estate_pct": "부동산주식: 발행법인 자산총액 중 부동산 등 가액 비율(%) 정수 또는 null",
      "listed": "부동산주식: 증권시장 상장 주식인가: true | false | null",
      "by_merger": "유가증권 양도: 합병으로 피합병법인 보유 주식이 합병법인에 이전된 것인가: true | false | null",
      "via_market": "유가증권 양도: 국내사업장 없는 외국법인이 증권시장을 통해 양도했는가: true | false | null",
      "ownership_pct": "유가증권 양도: 양도자와 특수관계인이 양도 연도와 직전 5년 중 보유한 최고 지분율(%) 정수 또는 null",
      "other_kind": "기타소득의 목: 'penalty'(위약금·배상금) | 'benefit'(국내에서 하는 사업·용역·국내 자산과 관련하여 받은 경제적 이익) | 'misc' | null",
      "exceeds_loss": "기타소득(penalty): 재산권 계약의 위약·해약으로 받은 것으로서 본래 계약 내용이 되는 지급 자체에 대한 손해를 넘는 배상인가: true | false | null",
      "recipient_business_in_korea": "기타소득(benefit): 소득을 얻은 외국법인·비거주자 자신이 국내에서 하는 사업·용역·보유 자산과 관련된 이익인가: true | false | null",
      "payer_business_related": "기타소득(benefit): 지급자 등 다른 자가 국내에서 하는 사업과 관련된 이익인가: true | false | null",
      "treaty_bars": "소득의 명의상 수취인에게 그 거주지국과의 조세조약을 문언대로 적용하면 이 과세(제한세율을 넘는 추가 징수 포함)가 허용되지 않는가: true | false | null",
      "conduit": "명의상 수취인이 그 소득을 지배·관리할 능력이 없고 조세회피 목적으로 세운 명목상 회사라고 법원이 인정했는가: true | false | null",
      "owner_treaty_bars": "법원이 실질귀속자로 본 자를 기준으로 조세조약을 적용해도 이 과세가 허용되지 않는가: true | false | null",
      "assessed_on": "처분이 납세의무자(원천납세의무자)로 삼은 자가 외국 단체(펀드·파트너십) 자체이면 'entity', 그 단체의 구성원(투자자)이면 'members', 단체 문제가 없으면 null",
      "distributes_profit": "그 단체가 구성원에게 이익을 분배하는 영리단체인가: true | false | null",
      "entity_separate": "그 단체가 설립지 법령과 실질에 비추어 구성원과 독립된 권리·의무의 귀속주체(법인세법상 외국법인)라고 법원이 인정했는가. 심리되지 않았으면 null: true | false | null",
      "vehicle_treaty_liable": "국외투자기구(2020년 이후 소득): 조세조약상 설립지국에서 납세의무를 지고 조약 혜택 요건을 갖추었는가: true | false | null",
      "vehicle_treaty_owner": "국외투자기구: 조세조약에서 수익적 소유자로 취급되고 조약 혜택 요건을 갖추었는가: true | false | null",
      "investors_proven": "국외투자기구: 기구가 자기 투자자를 입증했는가: true | false | null",
      "holding": "대법원 판단이 '그 소득을 그 구분의 국내원천소득으로 그 납세의무자에게 과세할 수 있다'이면 'lawful', 없다면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 경정청구 거부처분도 과세 가부 기준으로 쓴다. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'source_met' | 'source_not_met' | 'treaty' | 'substance'(실질귀속) | 'taxpayer'(단체·구성원, 세목) | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 필드에는 법원이 인정한 사실이나 하위 요건만 적는다. '국내원천소득이다', '과세할 수 있다' 같은 결론은 holding에만 쓴다.
- 한 판결에서 소득·납세의무자별로 결론이 다르면 쟁점을 나눈다. 같은 이유로 같은 결론이면 한 쟁점으로 둔다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 법원이 판단하지 않은 것은 추측하지 말고 null.
- treaty_bars는 조약 문언을 명의상 수취인에게 적용한 결과이고, 실질귀속을 따진 결과는 conduit과 owner_treaty_bars에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
