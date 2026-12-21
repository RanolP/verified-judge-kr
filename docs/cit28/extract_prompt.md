# 판례 구조화 추출 지침 (지급이자 손금불산입·업무무관 자산·업무무관 가지급금: 법인세법 제27조·제28조, 구 법인세법 제18조의3)

목적: 대법원 판결을 읽고 '업무무관 자산(비업무용 부동산)·특수관계인에 대한 업무무관 가지급금 등을 이유로 차입금 지급이자(또는 그 자산의 취득·관리비용)를 손금불산입한 처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
이 조문들과 무관한 쟁점(부당행위계산 인정이자 익금산입만 다투는 부분, 일반 손금·접대비·기부금, 대손금·대손충당금만 문제되는 부분, 건설자금이자, 채권자 불분명 사채이자, 수입배당금 익금불산입(2001년 이후의 제18조의3), 비사업용 토지 양도소득(제55조의2), 절차·신의칙 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 법인세법(… 개정되기 전의 것)' 등 이 쟁점 조문에 붙은 표기 문자열 또는 null", "law_promulgation_no": "그 표기의 법률 공포번호 숫자(여럿이면 가장 이른 것) 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'loan'(특수관계인에 대한 업무무관 가지급금: 법 제28조①4호 나목, 구 법 제18조의3①3호·②2호) | 'realty'(업무무관 부동산·비업무용 부동산: 법 제27조 1호·제28조①4호 가목, 영 제49조, 구 법 제18조의3①1호·구 ①3호, 구 법 제16조 7호의 취득·관리비용) | 'share'(구 법 제18조의3의 '다른 법인의 주식' 보유, 1998 사업연도까지) | 'leverage_realty'(구 법 제18조의3②3호: 차입금 과다 법인이 보유한 임야·농경지·목장용·임대전용 등 용도 부동산, 1998 사업연도까지) | 'borrowing'(자산 해당 여부가 아니라 손금불산입 계산의 전제인 '차입금'에 포함되는지: 영 제53조④) | 'expense'(법 제27조 2호·영 제50조의 업무무관 지출) | 'other'",
      "event_date": "손금불산입이 문제된 사업연도의 종료일 YYYY-MM-DD(여러 사업연도면 가장 이른 것). 판결문에 사업연도가 없으면 null",
      "disallowed_items": "이 쟁점에서 과세관청이 손금불산입한 것의 목록. 'interest'(차입금 지급이자), 'asset_cost'(자산 취득·관리비용, 공과금 등), 'bad_debt'(대손금·대손충당금), 'deemed_interest'(인정이자 익금산입이 같은 사실로 함께 다투어짐) 중 해당하는 것. 예: [\"interest\", \"deemed_interest\"]",
      "nonprofit_purpose_business": "납세의무자가 비영리법인이고 그 거래가 수익사업이 아닌 고유목적사업을 위한 것인가: true | false | null(비영리법인이 아니거나 언급 없음)",

      "related_party": "[loan] 법인으로부터 그 자금을 직접 받은(또는 채무를 지는) 상대방이 법인의 특수관계인(특수관계자)인가: true | false | null. 특수관계 없는 제3자와 거래하였고 특수관계인은 간접적으로 이익을 얻었을 뿐이면 false",
      "transaction": "[loan] 문제된 거래의 형태. 'lending'(금전 대여, 예치, 선급금 명목 장기 미정산 등 직접 자금을 건넨 것. 특수관계인이 발행한 사채·기업어음·교환사채를 인수·매입한 것 포함) | 'quasi_loan'(구상금·대위변제·대납 등 상대방이 부담할 돈을 대신 내주어 생긴 채권) | 'delayed_collection'(매매대금·공사대금·사용료·배당금 등 받을 채권의 회수를 늦춘 것) | 'collateral'(예금 등 자산을 담보로 제공하여 상대방이 제3자로부터 대출받게 한 것) | 'payment'(자산 매입대금, 자기주식 취득대금 등 대가로 지급한 것) | null",
      "business_related": "[loan] 법원이 그 자금 제공이 법인의 목적사업·영업내용에 비추어 업무와 관련이 있다고 보았는가: true | false | null(법원이 판단하지 않았거나 더 심리하라고 함). 금융업 법인의 주된 수익사업으로서의 대여이면 true",
      "interest_charged": "[loan] 상대방으로부터 이자(수익률·할인율 포함)를 받기로 하였는가: true | false | null",
      "delay_justified": "[loan, transaction이 delayed_collection] 회수를 늦춘 데 정당한 사유가 있다고 법원이 인정하였는가(이행기를 장래의 일정한 사유 발생 시로 정한 데 정당한 사유가 있는 경우, 상대방의 변제자력이 없어 회수할 수 없었던 부분 포함): true | false | null(법원이 판단하지 않았거나 더 심리하라고 함)",
      "valid_cause": "[loan, transaction이 payment] 그 대가 지급의 원인인 거래(매매, 주식소각을 위한 자기주식 취득 등)가 유효하고 가장행위가 아니라고 법원이 인정하였는가: true | false | null(법원이 판단하지 않았거나 더 심리하라고 함)",

      "ground": "[realty] 과세관청이 그 부동산을 업무무관(비업무용)으로 본 근거 유형. 'unused'(일정 기간이 지나도록 또는 처분할 때까지 법인의 업무에 직접 사용하지 않음) | 'trading'(매매용 부동산) | 'listed_type'(구 시행규칙 제18조가 용도·종류 자체로 비업무용 부동산으로 열거한 것: 임야, 휴양시설업용·골프장용 토지, 수입금액 비율 미달 임대용 부동산, 기준면적 초과 부속토지 등) | null",
      "acquisition_valid": "[realty] 법인이 그 부동산의 소유권을 유효하게 취득하였는가(취득 원인이 무효이면 false, 등기가 남아 있어도 같다. 나중에 합의해제로 반환하였더라도 그때까지 유효하게 보유하였으면 true): true | false | null",
      "acquire_date": "[realty] 취득일 YYYY-MM-DD(유상승계취득은 대금청산일, 판결이 취득일로 본 날) 또는 null",
      "grace_class": "[realty] 유예기간 구분에 쓰는 부동산 종류. 'special_site'(공장용 부지, 기업부설연구소 부지, 민간투자 사회기반시설 사업용 토지, 관광단지 조성용 토지, 주택·아파트형공장 신축판매용 토지) | 'contractor_site'(건설업 법인의 건물 신축판매용 토지) | 'building_site'(그 밖의 건축물·시설물 신축용 토지) | 'trading'(부동산매매업을 주업으로 하는 법인의 매매용 부동산) | 'bare_land'(신축용이 아닌, 건축물·시설물 없는 토지) | 'other'(그 밖의 부동산) | null",
      "grace_months": "[realty] 판결이 그 부동산에 적용한다고 적은 유예기간(개월 수, 예: 6월→6, 2년→24, 5년→60). 판결문에 없으면 null",
      "use_start_date": "[realty] 법인이 그 부동산을 업무에 직접 사용하기 시작한 날(건설 착공일 포함. 착공신고만 하고 실제 착공하지 않았으면 실제 착공일) YYYY-MM-DD. 사용한 적이 없거나 판결문에 없으면 null",
      "disposed_date": "[realty] 양도·반환 등으로 처분한 날 YYYY-MM-DD 또는 null",
      "directly_used": "[realty] 문제된 사업연도에 법인이 그 부동산을 업무(법령이 정한 업무, 등기부상 목적사업)에 직접 사용하고 있었다고 법원이 인정하였는가: true | false | null",
      "type_exception_met": "[realty, ground가 listed_type] 그 열거 유형의 단서 요건(그 용도 사업을 주업으로 함, 수입금액 비율 충족, 기준면적 이내 등)을 충족하여 열거 유형에서 빠지는가: true | false | null",
      "main_business_realty": "[realty, ground가 trading] 법인이 부동산매매업을 주업으로 하는가(법원의 인정): true | false | null. 아래 두 금액이 판결문에 있으면 그것도 적는다",
      "realty_sales_3y": "[realty, ground가 trading] 해당 사업연도와 직전 2개 사업연도의 부동산매출액 합계(원, 정수). 토지뿐 아니라 그 지상에 신축한 주택 등 건물의 분양매출액을 포함한 금액. 없으면 null",
      "total_revenue_3y": "[realty, ground가 trading] 같은 3개 사업연도의 총수입금액 합계(원, 정수). 없으면 null",
      "restriction_kind": "[realty] 부동산 사용의 금지·제한이 주장되었으면 그 형태. 'statute'(법령 규정 자체가 직접 사용을 금지·제한) | 'administrative'(행정청의 건축허가 통제, 여신규제에 따른 승인 거부 등 행정작용으로 현실적으로 사용이 금지·제한) | 'none'(법원이 금지·제한에 해당하지 않는다고 봄: 예고등기로 처분이 사실상 제한된 것 등) | null(주장 없음)",
      "restriction_start": "[realty] 그 금지·제한이 시작된 날 YYYY-MM-DD 또는 null",
      "restriction_end": "[realty] 그 금지·제한이 해제된 날 YYYY-MM-DD 또는 null",
      "restriction_blocks_intended_use": "[realty] 그 금지·제한이 취득 후에 생겼고 법인이 취득 당시 가졌던 구체적 사용 목적을 실제로 막았다고 법원이 인정하였는가: true | false | null",
      "listed_exclusion": "[realty] 사용 금지·제한 외에, 시행규칙이 열거한 그 밖의 제외사유(부득이한 사유: 임대료가 법령·주무부장관 승인으로 제한됨, 법원에 의한 사용금지, 법령상 의무 보유 최소면적 이내, 건축물 멸실·철거 후 일정 기간 등)의 요건을 충족한다고 법원이 인정하였는가: true | false | null(주장 없음)",
      "justified_reason": "[realty] 유예기간 안에 업무에 사용하지 못한 데 '정당한 사유'가 있다고 법원이 인정하였는가: true | false | null(주장 없음)",

      "own_name": "[share] 그 주식을 법인 자신의 명의로 보유하는가: true | false | null",
      "beneficial_holder": "[share] 명의와 관계없이 법인이 실질적으로(자기 계산으로) 그 주식을 취득·보유하는가: true | false | null",
      "excluded_share": "[share] 시행령이 적용 제외로 정한 주식(기관투자자 취득 주식, 외국법인 직접 출자 주식 등)인가: true | false | null",
      "book_value_positive": "[share] 그 주식의 세무상 장부가액이 0보다 큰가(재평가적립금 자본전입 무상주는 재평가 전 0): true | false | null",
      "excess_borrowing": "[share, leverage_realty, 1991~1993 사업연도의 loan] 법인이 '대통령령이 정하는 기준을 초과하여 차입금을 보유한 법인'(차입금이 자기자본의 2배 초과 등)인가: true | false | null",
      "borrowings": "[위와 같음] 차입금(원, 정수) 또는 null",
      "equity": "[위와 같음] 자기자본(원, 정수) 또는 null",
      "listed_use": "[leverage_realty] 부동산이 법령이 정한 용도(임야·농경지·목장용·임대전용 등)에 쓰이는가: true | false | null",
      "use_exception_met": "[leverage_realty] 그 용도 부동산의 예외 요건(시행규칙이 정한 제외 부동산)에 해당하는가: true | false | null",
      "free_use": "[leverage_realty] 임대전용 여부가 문제된 경우, 대가를 받는 임대가 아니라 타인에게 무상으로 사용하게 한 것인가: true | false | null",

      "financial_institution": "[borrowing] 법인이 시행령이 정한 금융회사(금융기관)인가: true | false | null",
      "raised_from_public": "[borrowing] 문제된 자금이 예금 수입, 예금증서·채무증서 발행 등으로 불특정 다수인으로부터 조달한 것인가(특정 금융기관을 상대로 총액인수 방식으로 사모 발행한 사채는 false): true | false | null",

      "holding": "대법원 판단이 '그 손금불산입 처분 부분 적법'이면 'lawful', '위법'이면 'unlawful', 대법원이 요건 사실을 확정하지 않고 더 심리하라고 하여 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원이 쟁점 요건에 관해 밝힌 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'nonbusiness_loan' | 'not_loan' | 'business_related' | 'justified_delay' | 'not_related_party' | 'nonbusiness_realty' | 'excluded_realty' | 'not_acquired' | 'used_for_business' | 'justified_reason' | 'share_held' | 'listed_use_realty' | 'borrowing_included' | 'nonprofit_purpose' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에서 자산·거래·사업연도별로 결론이나 근거가 다르면 쟁점을 나눈다(예: 대여금 부분과 미회수 공사대금 부분, 토지별).
- 같은 사실로 지급이자 손금불산입과 인정이자 익금산입이 함께 다투어지면 kind는 loan으로 두고 holding은 **지급이자 손금불산입(가지급금 해당 여부) 부분**만 기준으로 쓴다. 인정이자(부당행위계산)만 다투어진 부분은 kind 'other'.
- 대손금·대손충당금만 문제된 쟁점은 kind를 loan으로 두되 disallowed_items를 ["bad_debt"]로 적는다.
- 위헌·위임 한계 주장만 판단한 부분은 따로 쟁점으로 나누지 않고, 해당 자산 쟁점의 legal_rules에 적는다. 그 판결에 자산 해당 여부 판단이 없으면 kind에 맞는 쟁점 하나로 두고 사실 필드는 판결문에 있는 것만 채운다.
- 사실 필드는 법원이 인정한 사실·하위 요건 판단만 적는다. 최종 결론(손금불산입이 적법한가)을 사실 필드에 옮기지 않는다. 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. kind에 해당하지 않는 묶음의 필드는 null.
- 금액은 원 단위 정수, 날짜는 YYYY-MM-DD(일자가 없으면 해당 월의 1일로 쓰지 말고 null).
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
