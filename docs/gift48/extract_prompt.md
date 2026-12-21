# 판례 구조화 추출 지침 (공익법인 출연재산의 과세가액 불산입과 사후관리: 상속세 및 증여세법 제16조·제48조, 구 상속세법 제8조의2)

목적: 대법원 판결을 읽고 '공익법인 등에 출연한 재산의 과세가액 불산입 배제 또는 사후관리 위반을 이유로 한 과세처분(상속세·증여세·가산세)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.

쟁점은 **과세관청이 든 과세 근거**(처분의 내용)별로 나누고 `kind`에 적는다. 과세 근거와 거래 사실은 따로 적는다: `kind`는 과세관청이 무엇을 이유로 과세했는가이고, 나머지 필드는 판결이 인정한 사실이다.

| kind | 과세 근거 |
|---|---|
| `inheritance` | 상속세: 피상속인·상속인이 공익법인등(공익사업)에 출연한 재산을 상속세 과세가액에 산입(출연의 시기·이행·출연 상대방의 공익성, 상속인 귀속) |
| `gift` | 증여세: 출연받은 자가 공익법인등(공익사업)에 해당하지 않는다는 이유로 출연재산에 과세 |
| `stock` | 내국법인 주식·출자지분의 출연·취득이 발행주식총수의 일정 비율(5%·10%·20%)을 넘는다는 이유로 초과분을 과세가액에 산입하거나 과세 |
| `not_used` | 출연받은 재산을 직접 공익목적사업 외에 사용했거나 출연받은 날부터 3년(구법의 기간) 안에 직접 공익목적사업에 사용하지 않았다는 이유의 과세(부득이한 사유 주장 포함) |
| `income` | 출연재산을 수익용·수익사업용으로 운용한 소득(운용소득)을 공익목적사업 외에 썼거나 사용실적이 기준금액에 미달한다는 이유의 증여세·가산세 |
| `sale` | 출연재산 매각대금을 기준대로 직접 공익목적사업에 사용하지 않았다는 이유의 증여세·가산세 |
| `self_dealing` | 출연재산 등을 출연자·그 친족·특수관계인에게 임대차·소비대차·사용대차 등으로 사용·수익하게 했다는 이유의 증여세 |
| `director` | 출연자나 그 특수관계인이 이사 수의 5분의 1을 넘어 이사가 되었거나 임직원이 되었다는 이유의 가산세 |
| `other` | 그 밖의 쟁점: 증여재산·상속재산의 평가, 납세의무자·연대납세의무, 공익신탁(제17조), 부당행위계산, 신의칙·소급과세, 제척기간, 가산세 감면의 정당한 사유, 절차, 잔여재산 귀속·수혜자 제한 등 위 표에 없는 사후관리 사유 |

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세 및 증여세법(… 개정되기 전의 것)', '구 상속세법(…)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "위 표의 값",
      "event_date": "kind별 기준일 YYYY-MM-DD 또는 null. inheritance: 상속개시일(사망일). gift: 출연받은 날. stock: 그 주식을 출연받거나 취득한 날. not_used: 과세관청·판결이 과세사유가 생겼다고 본 날(3년이 지난 날, 사용할 수 없게 확정된 날, 용도 외 사용일), 없으면 처분일. income: 문제된 사업연도 종료일(여러 해면 가장 이른 해). sale: 매각일이 속하는 사업연도 종료일. self_dealing: 사용·수익하게 한 날. director: 문제된 사업연도 종료일.",
      "public_entity": "출연받은 자가 공익법인등(구법: 공익사업을 영위하는 자)에 해당한다고 판결이 보았는가: true | false | null(다툼 없으면 null)",

      "pledge_date": "[inheritance] 출연하기로 한 약정·의사표시·기부증서 작성일(재산이 실제로 넘어가기 전의 것). 여러 번이면 가장 늦은 날. YYYY-MM-DD 또는 null",
      "perform_date": "[inheritance] 출연이 현실적으로 이행된 날(금전 지급일, 소유권이전등기일, 주식 입고일) YYYY-MM-DD 또는 null",
      "performed": "[inheritance] 출연이 현실적으로 이행되었는가(재산이 실제로 넘어갔는가): true | false | null",
      "decedent_pledge": "[inheritance] 피상속인이 생전에 스스로 출연했거나 생전에 출연을 약정·의사표시해 둔 것인가(상속인이 그 약정을 이행한 경우 포함): true, 상속인이 상속 후 자기 의사로 출연한 것이면 false, 불명 null",
      "abroad": "[inheritance] 피상속인이나 상속인이 외국에 주소를 두었는가: true | false | null",
      "delay_legal": "[inheritance] 출연이 늦어진 까닭이 법령상·행정상 사유(소유권 이전 지연, 공익법인 설립허가 지연 등 출연자가 어찌할 수 없는 장애)라고 판결이 인정했는가: true, 다른 사정(상속재산의 존재를 몰랐다 등)뿐이면 false, 지연이 쟁점이 아니면 null",
      "delay_end_date": "[inheritance] 그 법령상·행정상 사유가 끝난 날 YYYY-MM-DD 또는 null",
      "within_filing_deadline": "[inheritance] 판결이 '상속세 신고기한 안에 출연했다/기한이 지나 출연했다'고 직접 인정했으면 true/false, 그런 인정이 없으면 null",
      "reverted_to_heir": "[inheritance] 출연재산이나 그 이익이 상속인 또는 그 특수관계인에게 귀속되었다고 판결이 인정했는가: true | false | null",

      "shares_sum": "[stock] 출연·취득한 주식에 법이 합산하도록 한 주식(그 공익법인등이 이미 가진 같은 회사 주식, 출연자·특수관계인이 다른 공익법인등에 출연한 주식 등)을 더한 주식 수(정수) 또는 null",
      "shares_total": "[stock] 그 내국법인의 의결권 있는 발행주식총수(정수) 또는 null",
      "stake_percent": "[stock] 주식 수가 없고 판결이 합산 보유비율만 적었으면 그 비율(%) 숫자(예: 90, 7.5) 또는 null",
      "faithful": "[stock] 그 공익법인등이 성실공익법인등(2021년 이후 출연·취득이면 제48조 제11항의 요건을 갖춘 공익법인등)이라고 판결이 인정했는가: true | false | null",
      "conglomerate": "[stock] 그 공익법인등이 상호출자제한기업집단(구 대규모기업집단)과 특수관계에 있는가: true | false | null",
      "no_vote_charity": "[stock] 출연받은 주식의 의결권을 행사하지 않고 자선·장학·사회복지를 목적으로 하는 공익법인등인가: true | false | null",
      "issuer_related": "[stock] 그 내국법인이 출연자와 특수관계에 있는 내국법인(출연자 등이 주주·임원 현황상 지배하는 법인, 시행령이 정한 최대주주 요건 등)이라고 판결이 판단했는가: true | false | null",
      "minister_approved": "[stock] 주무부장관(주무관청)이 목적사업 수행에 필요하다고 인정했는가: true | false | null",
      "by_statute": "[stock] 공익법인의 설립·운영에 관한 법률 등 법령에 따라 한 출연인가: true | false | null",

      "received_date": "[not_used] 그 재산을 출연받은 날 YYYY-MM-DD 또는 null",
      "use_date": "[not_used] 직접 공익목적사업(이를 위한 수익용·수익사업용 운용 포함)에 사용하기 시작한 날 YYYY-MM-DD 또는 null",
      "used": "[not_used] event_date까지 그 재산을 직접 공익목적사업 등에 사용한 적이 있는가: true | false | null",
      "used_outside": "[not_used, income] 출연재산(income이면 운용소득)을 직접 공익목적사업 외의 용도에 사용했다고 판결이 인정했는가: true | false | null",
      "used_in_time": "[not_used] 출연받은 날부터 법정 기간(현행 3년) 안에 직접 공익목적사업 등에 사용했는가: true | false | null",
      "obstacle": "[not_used] 법령상·행정상 사유(인허가 불가, 행위제한, 사업부지 문제 등) 때문에 사용이 곤란했다는 사정이 인정되는가(그 사정이 '부득이한 사유'로 평가되는지는 묻지 않는다): true | false | null",
      "obstacle_known": "[not_used] 그 장애사유를 재산을 출연받을 당시 알았거나 조금만 주의했으면 쉽게 알 수 있었다고 판결이 인정했는가: true | false | null",
      "obstacle_overcome_other_cause": "[not_used] 출연 당시의 장애가 해소될 가능성이 충분했고 실제로 해소했는데 예측하지 못한 다른 사유로 사용하지 못했다고 판결이 인정했는가: true | false | null",
      "minister_recognized": "[not_used] 주무부장관(권한을 위임받은 자 포함)이 사용 곤란을 인정(사용기한 연장 승인 등)했는가: true | false | null",
      "reported": "[not_used] 출연재산 사용계획·진도 보고서 제출과 함께 그 사유를 관할 세무서장에게 보고했는가: true | false | null",
      "obstacle_end_date": "[not_used] 그 사유가 없어진 날(주무관청이 인정한 연장기한의 끝 포함) YYYY-MM-DD 또는 null",
      "use_impossible": "[not_used] 그 재산을 직접 공익목적사업 등에 사용할 수 없는 것으로 확정되었는가(법인 설립허가 취소, 해산 등): true | false | null",
      "not_attributable": "[not_used] 사용할 수 없게 된 데에 공익법인등에 책임을 돌릴 수 없는 특별한 사정이 있다고 판결이 인정했는가: true | false | null",

      "income_contributed": "[income] 출연재산 운용소득 금액(원, 정수): 출연재산으로 영위하는 수익사업의 소득과 출연재산을 수익의 원천에 사용해 생긴 소득(임대료·이자·배당)의 합계. 없으면 null",
      "income_unrelated": "[income] 출연재산과 무관한 수익사업에서 생긴 소득 금액(원) 또는 null",
      "income_tax": "[income] 그 소득에 대한 법인세 등과 이월결손금 합계(원) 또는 null",
      "income_used": "[income] 직접 공익목적사업에 사용한 실적(원) 또는 null",
      "short_on_total": "[income] 출연재산과 무관한 수익사업 소득까지 합한 금액을 기준으로 하면 사용실적이 기준금액에 미달하는가(과세관청의 계산이 그렇고 판결이 그 계산 자체는 다투지 않으면 true): true | false | null",
      "short_on_contributed": "[income] 출연재산 운용소득만을 기준으로 해도 사용실적이 기준금액에 미달하는가(운용소득 전부를 공익목적사업에 썼다고 인정되면 false): true | false | null",

      "sale_proceeds": "[sale] 매각대금(원) 또는 null",
      "used_within_1y": "[sale] 매각 사업연도 종료일부터 1년 안에 직접 공익목적사업에 사용한 누계(원) 또는 null",
      "used_within_2y": "[sale] 2년 안 누계(원) 또는 null",
      "used_within_3y": "[sale] 3년 안 누계(원) 또는 null",

      "related_user": "[self_dealing] 사용·수익한 자가 출연자, 그 친족, 출연자가 출연한 다른 공익법인등 또는 이들의 특수관계인이라고 판결이 인정했는가: true | false | null",
      "fair_price": "[self_dealing] 정상적인 대가를 주고받는 등 법령이 정한 제외 사유에 해당한다고 판결이 인정했는가: true | false | null",

      "related_directors": "[director] 출연자와 그 특수관계인인 이사의 수(정수) 또는 null",
      "directors": "[director] 현재 이사 수(정수) 또는 null",
      "related_employee": "[director] 출연자나 그 특수관계인이 이사 아닌 임직원이 되었는가: true | false | null",

      "holding": "대법원 판단이 '그 과세 근거에 관하여 과세처분이 적법하다(과세가액에 산입하거나 추징·가산세를 매길 수 있다)'이면 'lawful', '위법하다(불산입, 추징 제외)'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_contributed_in_time' | 'contributed' | 'not_public_entity' | 'stock_excess' | 'stock_within_limit' | 'not_used' | 'unavoidable_reason' | 'no_unavoidable_reason' | 'income_shortfall' | 'no_shortfall' | 'sale' | 'self_dealing' | 'director' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 대괄호의 kind가 아닌 필드는 null로 둔다. 모든 쟁점에 위 키가 다 있어야 한다.
- `kind`는 처분 사유다. 예컨대 과세관청이 '3년 내 미사용'을 이유로 과세했고 법인이 부득이한 사유를 주장했으면 `not_used`이고, 부득이한 사유에 관한 사실은 `obstacle*`, `minister_recognized` 등에 적는다.
- 사실 필드에는 결론을 적지 않는다. `obstacle`은 "부득이한 사유가 있다"는 평가가 아니라 법령상·행정상 장애라는 사정의 존재다. `delay_legal`도 같다.
- `pledge_date`와 `perform_date`를 가른다. 기부 약정서·기부증서 작성, 헌금 의사표시, 절차 이행의 위임은 `pledge_date`이고, 돈이 지급되거나 등기·명의개서·계좌 입고가 된 날이 `perform_date`다.
- 금액·주식 수는 판결문에 숫자로 적힌 것만 옮긴다. 비율만 있으면 `stake_percent`에 적는다.
- 2000년 전 판결(구 상속세법 제8조의2, 제34조의7 등)도 같은 필드로 적는다. 구법의 사용기간이 3년이 아니면 `used_in_time`은 그 판결이 든 기간을 기준으로 적는다.
- 한 판결에서 재산·사업연도·과세 근거별로 결론이 다르면 쟁점을 나눈다. 결론이 같은 여러 사업연도는 한 쟁점으로 묶는다.
- holding은 그 쟁점의 결론만 적는다. 같은 판결이 다른 이유로 파기했더라도 이 쟁점에 관한 판단만 본다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
