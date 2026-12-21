# 판례 구조화 추출 지침 (상속세 과세가액: 상속세 및 증여세법 제13조·제14조·제15조, 구 상속세법 제4조·제7조의2)

목적: 대법원 판결을 읽고 '상속세 과세가액 산정에 관한 과세관청의 처분이 그 항목에 관하여 적법한가' 판단만 JSON으로 구조화한다.
다루는 항목은 셋이다.

- **gift_addition** (제13조, 구 상속세법 제4조 제1항): 피상속인이 상속개시 전 일정 기간 안에 증여한 재산가액을 상속세 과세가액에 **가산**한 것이 적법한가. 채무 등이 상속재산가액을 넘을 때 그 초과액(음수 잔액)을 어떻게 처리했는가도 여기에 넣는다.
- **presumed** (제15조 제1항, 구 상속세법 제7조의2 제1항): 상속개시 전 처분한 재산의 대금, 인출한 예금 등, 부담한 채무 가운데 용도가 객관적으로 명백하지 않은 금액을 상속받은 것으로 보아(추정하여) 과세가액에 **산입**한 것이 적법한가.
- **deduction** (제14조, 구 상속세법 제4조 제1항·제2항): 공과금·장례비용·채무를 상속재산가액에서 **공제(차감)** 하지 않은(또는 일부만 공제한) 것이 적법한가.

Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.

아래는 kind 'other'로 둔다(사실 필드는 전부 null이어도 된다): 상속재산·증여재산의 **평가**(시가·보충적 평가), 어떤 재산이 상속재산에 속하는가(명의신탁 재산, 채권의 존부, 보험금·퇴직금 등 간주상속재산), 상속공제(배우자공제 등), 공익법인 출연재산의 과세가액 불산입, 증여세액공제·신고세액공제, 가산세, 납세의무자·연대납부, 부과제척기간·고지 절차, 추정상속재산이 다른 공제의 대상이 되는가 같은 파생 쟁점.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "판결이 제13~15조(구 상속세법 제4조·제7조의2)에 붙인 법률 표기를 그대로. 예: '구 상속세 및 증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것)', '구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것)'. '구'가 없이 '상속세 및 증여세법'이라고만 쓰면 그대로 '상속세 및 증여세법'. 법률 표기가 없으면 null",
    "law_promulgation_no": "위 표기의 '법률 제N호' 숫자(문자열) 또는 null. 참조조문과 본문의 번호가 다르면 본문 것"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'gift_addition' | 'presumed' | 'deduction' | 'other'",
      "event_date": "상속개시일(피상속인 사망일, 실종선고는 선고일) YYYY-MM-DD. 판결문에 날짜가 없으면 null(선고일이나 처분일을 넣지 않는다)",
      "resident": "피상속인이 거주자인가: true | false(비거주자라고 판결이 적은 경우) | null",

      "gift_date": "[gift_addition, 또는 deduction의 gift_debt] 세법상 증여시기 YYYY-MM-DD(증여의제·증여추정이면 법이 정한 그 증여시기, gift_debt는 증여계약일). 여러 번이면 가장 이른 날. 없으면 null",
      "donee_is_heir": "[gift_addition, gift_debt] 수증자가 **상속개시 당시** 상속인인가: true | false(법인, 사위·며느리, 손자(대습상속 아님), 이혼한 전 배우자 등) | null",
      "gift_proven": "[gift_addition] 피상속인이 그 재산을 증여한 사실을 법원이 인정했는가: true | false(증여가 아니라고 보았거나 증명이 없다고 본 경우) | null(다툼 없음)",
      "within_period": "[gift_addition, gift_debt] 그 증여(증여채무)가 법이 정한 합산기간 안이라고 법원이 판단했는가: true | false | null. 날짜만 있고 기간 판단이 없으면 null",
      "domestic_asset": "[gift_addition, 피상속인이 비거주자일 때] 증여재산이 국내에 있는 재산인가: true | false | null",
      "excluded_gift": "[gift_addition] 그 증여재산이 법이 가산 대상에서 뺀 재산(공익법인 등에 출연한 재산, 공익신탁 재산, 장애인이 증여받은 재산, 합산배제증여재산 등 제13조 제3항·구 상속세법 제4조 제1항 단서류)이라고 법원이 인정했는가: true | false | null",
      "deductions_exceed_estate": "[gift_addition] 공과금·장례비용·채무의 합계가 상속재산가액보다 많은가(차감하면 음수): true | false | null",
      "excess_ignored": "[gift_addition] 처분(과세관청)이 그 초과액(음수 잔액)을 없는 것(0)으로 보고 증여재산가액 전부를 과세가액으로 삼았는가: true | false | null",

      "amount_1y": "[presumed] 상속개시일 전 **1년 이내**에 피상속인이 재산을 처분하여 받은 금액, 재산에서 인출한 금액(재입금액을 빼기 전 총액) 또는 부담한 채무의 합계. 재산 종류별(현금·예금·유가증권 / 부동산 / 기타)로 다투면 그 종류의 금액. 원 단위 정수, 없으면 null",
      "redeposit_1y": "[presumed, 예금 인출] 같은 1년 동안 그 계좌 등에 다시 입금(예입)된 금액. 법원이 '인출금과 관계없이 별도로 조성된 금액'이라고 확인한 입금액은 빼고 적는다. 정수 또는 null",
      "amount_2y": "[presumed] 상속개시일 전 **2년 이내** 금액(1년 이내분 포함). 정수 또는 null",
      "redeposit_2y": "[presumed] 같은 2년 동안의 재입금액(위와 같은 기준). 정수 또는 null",
      "unexplained_amount": "[presumed] 위 금액 가운데 용도(사용처)가 입증되지 않았다고 법원이 인정한 금액. 전부 입증되었다고 보면 0. 정수 또는 null",
      "included_amount": "[presumed] 처분이 추정상속재산으로 과세가액에 실제로 넣은 금액. 정수 또는 null",
      "threshold_met": "[presumed] 금액이 판결문에 없을 때만: 처분·인출·채무부담 금액이 법이 정한 기간·금액 기준(예: 1년 이내 2억 원 이상)에 해당한다고 법원이 판단했는가: true | false | null",
      "usage_clear": "[presumed] 다투어진 금액의 용도가 객관적으로 명백하다(사용처가 입증되었다)고 법원이 인정했는가: true(전부 인정) | false(입증 부족으로 배척) | null",

      "item": "[deduction] 'public_charge'(공과금: 조세·공공요금 등) | 'funeral'(장례비용) | 'debt'(피상속인이 주채무자인 채무: 차용금·대출금·임대보증금 반환채무·미지급금 등) | 'guaranty'(피상속인이 남의 채무를 위해 진 연대보증채무·물상보증 책임) | 'gift_debt'(피상속인이 증여계약으로 진 이행의무) | null",
      "office_deducted": "[deduction] 처분(과세관청)이 그 금액을 이미 공제(차감)하였는가: true | false(공제를 부인) | null. 재산가액에서 직접 빼는 방식으로 반영했어도 true",
      "debt_proven": "[deduction] 상속개시 당시 피상속인이 그 채무(공과금)를 부담하고 있었다는 사실 자체를 법원이 증거로 인정했는가: true | false(존재·귀속이 인정되지 않음) | null(다툼 없음). 보증채무는 '보증을 선 사실'만 본다(주채무자의 자력은 principal_insolvent)",
      "named_borrower": "[deduction, 금융기관 대출금] 대출계약서상 채무자(대출명의자)가 피상속인인가: true | false(다른 사람 명의) | null",
      "sham": "[deduction, 금융기관 대출금] 그 대출계약이 통정허위표시로 무효이거나 채권자와 사이에 채무 귀속에 관한 별도 약정이 있다고 법원이 인정했는가: true | false | null",
      "principal_insolvent": "[deduction, guaranty] **상속개시 당시** 주채무자가 변제불능(무자력)이어서 피상속인이 이행할 수밖에 없고 구상권을 행사해도 변제받을 가능성이 없다고 법원이 인정했는가: true | false(그렇게 볼 수 없거나 증명이 없다) | null",
      "later_fixed": "[deduction, guaranty] 상속개시 **뒤에** 채권자가 상속인을 상대로 낸 보증채무 이행소송의 판결이 확정되고 주채무자 등에게 구상해도 변제받을 가능성이 없게 되었다고 법원이 인정했는가: true | false | null",
      "refusal_of_claim": "[deduction] 다투는 처분이 상속세 부과처분이 아니라 (후발적) 경정청구에 대한 거부처분인가: true | false | null",
      "security": "[deduction, 피상속인이 비거주자일 때] 그 채무를 담보·보전하는 수단: 'lien'(유치권) | 'pledge'(질권) | 'mortgage'(저당권·근저당권) | 'jeonse'(전세권) | 'lease'(임차권·임대차보증금) | 'transfer_security'(양도담보) | 'movable_security'(동산·채권담보권) | 'attachment'(가압류·압류로 보전되었을 뿐) | 'unsecured'(담보 없음) | null",
      "business_books": "[deduction, 비거주자] 국내 사업장에 비치·기장한 장부로 확인되는 사업상 공과금·채무인가: true | false | null",
      "relates_to_asset": "[deduction, 비거주자의 공과금] 당해(국내) 상속재산에 관한 공과금인가: true | false | null",
      "funeral_spent": "[deduction, funeral] 법원이 인정한 장례에 직접 든 금액(봉안시설·납골시설·자연장지 사용료 제외). 정수 또는 null",
      "shrine_spent": "[deduction, funeral] 봉안시설(납골시설)·자연장지 사용에 든 금액. 정수 또는 null",
      "funeral_allowed": "[deduction, funeral] 처분이 장례비용으로 공제한 금액. 정수 또는 null",

      "holding": "대법원 판단이 그 항목에 관하여 '처분 적법'(가산·산입이 정당, 또는 공제 부인이 정당)이면 'lawful', '위법'(가산·산입할 수 없다, 공제하여야 한다, 산정방법이 틀렸다)이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'gift_within_period' | 'gift_outside_period' | 'gift_proven' | 'gift_not_proven' | 'negative_balance' | 'presumption_applies' | 'below_threshold' | 'usage_proven' | 'debt_not_proven' | 'debt_deductible' | 'guaranty_not_final' | 'nonresident_limit' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지, 처분이 무엇을 얼마나 가산·산입·공제 부인했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 공제 항목·증여·추정 항목마다 결론이나 사실이 다르면 쟁점을 나눈다(예: 차용금채무와 연대보증채무는 따로).
- **처분의 내용과 거래 사실을 구분한다.** `excess_ignored`, `included_amount`, `office_deducted`, `funeral_allowed`, `refusal_of_claim`은 과세관청이 한 일이고, 나머지는 법원이 인정한 사실·하위 판단이다. 원심과 대법원의 인정이 다르면 대법원 것을 적는다.
- `debt_proven`, `gift_proven`, `usage_clear`, `principal_insolvent`는 "증명이 없다·인정하기 어렵다"로 배척된 경우 false다. 판결이 그 점을 언급하지 않으면 null.
- `holding`은 납세자에게 유리한지로 쓰지 않는다. 처분이 그 항목에서 유지되면 lawful, 그 항목 때문에 (일부라도) 취소되어야 하면 unlawful.
- 금액은 판결문에 숫자로 적힌 것만 원 단위 정수로 옮긴다(예: "7억 1,474만 원" → 714740000). 미화 등 외화는 원화 환산액이 있으면 그것을, 없으면 null.
- 상고이유가 부적법하여 본안 판단이 없는 부분, 판단을 생략한 부분은 쟁점으로 만들지 않거나 kind 'other', holding 'other'.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
