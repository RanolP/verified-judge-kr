# 판례 구조화 추출 지침 (자본거래 등에 따른 이익의 증여: 상속세 및 증여세법 제38조~제42조의3, 제45조의3·제45조의5)

목적: 대법원 판결을 읽고 '자본거래 등에 따른 이익의 증여(합병·증자·감자·현물출자·전환사채·특정법인·상장·그 밖의 이익) 개별 규정의 과세요건을 충족하여 증여세 부과처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

다음은 kind 'other'로 둔다(다른 영역이 다룬다).
- 증여세 완전포괄주의 일반(제2조·제4조: 개별 규정이 없는 이익을 증여로 과세할 수 있는가), 저가양수·고가양도(제35조) 자체의 요건, 명의신탁 증여의제(제45조의2), 재산 평가방법 일반(제60조~제63조: 시가·보충적 평가·매매사례가액)
- 증여세가 아닌 세목(법인세 부당행위계산·익금산입, 소득금액변동통지 등). 상증세법 제38조~제42조의 산식을 준용했더라도 처분이 증여세가 아니면 'other'이고, 선언한 법리는 legal_rules에 적는다.
- 절차·가산세·제척기간.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세 및 증여세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "그 법률 공포번호 숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "과세관청이 처분 근거로 삼은 규정 유형. 'merger'(제38조 합병) | 'capital_increase'(제39조 증자, 2000년 이전 고가 실권주 등 구 제42조·구 시행령 제31조의2 포함) | 'capital_reduction'(제39조의2, 구 제39조①2호 감자) | 'in_kind'(제39조의3 현물출자) | 'convertible'(제40조 전환사채등) | 'specific_corp'(구 제41조, 제45조의5 특정법인) | 'listing'(제41조의3 상장 이익) | 'merger_listing'(제41조의5 합병 상장 이익) | 'use_service'(2004~2015 제42조①1·2호, 2016~ 제42조 재산사용·용역제공) | 'reorg'(2004~2015 제42조①3호 그 밖의 자본 증감·조직변경, 2016~ 제42조의2) | 'value_rise'(2004~2015 제42조④, 2016~ 제42조의3 재산가치 증가) | 'related_sales'(제45조의3) | 'transfer35'(자본거래·주식의 포괄적 교환에 제35조를 적용해 과세했고 적용 조문이 다투어진 경우에만) | 'other'",
      "subtype": "capital_increase: 'low_reallot'(저가 발행·실권주 재배정, ①1가) | 'low_no_reallot'(저가·실권주 미배정, ①1나) | 'low_direct'(저가·제3자 직접배정 또는 균등 초과배정, ①1다·라) | 'high_reallot'(고가·실권주 재배정, ①2가) | 'high_no_reallot'(①2나) | 'high_direct'(①2다·라) | 'similar'(①3호 유사 이익, 2001~2015). capital_reduction·in_kind: 'low' | 'high'. use_service: 'free'(무상) | 'low' | 'high'. 그 밖은 null",
      "event_date": "증여일(합병등기일, 주금납입일, 감자 주총결의일, 채무면제·증여 등 거래일, 상장 이익은 정산기준일) YYYY-MM-DD 또는 null. 기간으로 적혀 있으면 그 쟁점 기간의 마지막 날. 한 쟁점에 거래가 여럿이면 가장 이른 날",
      "disposition_date": "부과처분(결정·경정)일 YYYY-MM-DD 또는 null",
      "applied_law_no": "이 쟁점의 과세요건 사실에 적용된 법률 버전이 판결 머리의 law_version과 다르게 적혀 있으면 그 '…호로 개정되기 전의 것'의 공포번호. 같거나 없으면 null",
      "transaction_exists": "과세 대상 거래(증자·합병 등)가 실제로 유효하게 존재한다고 판결이 보았는가: true | false | null(다툼 없음)",
      "share_exchange": "거래가 상법 제360조의2 등 주식의 포괄적 교환·이전인가: true | false | null",
      "special_relation": "그 규정이 정한 당사자 사이의 특수관계(합병은 특수관계 법인 간 합병)를 판결이 인정했는가: true | false | null",
      "just_cause": "특수관계 없는 자 사이에서 거래의 관행상 정당한 사유가 있다고 판결이 인정했는가: true | false | null",
      "avoidance_purpose": "증여세 회피 목적을 판결이 인정했는가: true | false | null(판단하지 않음)",
      "holder_pct": "합병·감자에서 이익을 얻은 주주(특수관계인 지분 포함)의 지분율(%) 숫자 또는 null",
      "holder_par": "그 주주 보유 주식의 액면가액 합계(원) 숫자 또는 null",
      "gain_amount": "판결이 인정한, 기준금액 판단 단위(합병은 주가가 과대평가된 합병당사법인별, 쟁점이 된 처분 부분별)의 이익액(원) 숫자 또는 null",
      "gain_ratio_pct": "기준 비율(%): 조문이 정한 차액 ÷ 기준가액 × 100. 판결에 적힌 경우만 숫자, 아니면 null",
      "value_before_sign": "거래 직전 1주당 평가가액(또는 법인 순자산가액)의 부호: 'negative' | 'zero' | 'positive' | null. 당사자 주장일 뿐 판결이 확정하지 않았으면 null",
      "value_after_sign": "거래 직후 1주당 평가가액의 부호: 'negative' | 'zero' | 'positive' | null",
      "negative_part_taxed": "이 쟁점에서 다투어진 과세 부분이 '음수이던 주식가액이 0원에 이르기까지의 증가분(음수 절대치 감소분)'인가: true | false | null",
      "gain_method": "과세관청이 이익을 산정한 방법. 'statutory'(그 규정의 산식·시가대로: 거래 전후 1주당 가액 비교 등) | 'transaction_share'(특정법인: 법인이 얻은 이익(증여·면제액 등)을 주식수로 나누거나 지분율을 곱한 금액을 그대로 주주의 이익으로 봄) | 'other_provision'(다른 조문의 산식을 유추적용) | null",
      "pre_value_basis": "'거래 전 1주당 평가가액'을 무엇으로 평가했는가: 'before_event'(거래일(주금납입일 등) 전의 시점·기간 기준) | 'after_event'(거래 뒤의 매매가액·증자가액 등) | null",
      "issuer_listed": "신주·전환사채 발행법인이 주권상장법인·협회등록(코스닥상장)법인인가: true | false | null",
      "public_offering": "증권거래법(자본시장법)상 유가증권의 모집(50인 이상 청약 권유)방법으로 배정했다고 판결이 인정했는가: true | false | null",
      "deemed_offering": "간주모집(청약 권유 50인 미만이나 전매기준 충족) 해당 여부: 'yes' | 'no' | 'unresolved'(다투어졌으나 판결이 확정하지 않고 심리하게 함) | null(다툼 없음)",
      "corp_type": "specific_corp에서 법인의 유형: 'loss'(결손금 있는 법인) | 'dormant'(휴업·폐업) | 'controlled'(지배주주와 친족이 지배하는 흑자 영리법인) | 'none'(어느 것도 아님) | null",
      "loss_two_years": "증여일이 속하는 사업연도 전 2년 내 사업연도부터 계속 결손금이 있었는가: true | false | null",
      "carryover_loss": "증여일 현재 이월결손금이 있었는가: true | false | null",
      "current_year_loss": "증여일이 속하는 사업연도에 결손금이 있었는가(증여 등 익금산입 전 기준): true | false | null",
      "control_ratio_pct": "지배주주와 그 친족의 주식보유비율(%) 숫자 또는 null",
      "acquire_date": "listing·merger_listing: 주식등을 증여받거나 취득한 날 YYYY-MM-DD 또는 null",
      "listing_date": "listing: 상장일(등록일), merger_listing: 합병등기일 YYYY-MM-DD 또는 null",
      "holding": "아래 '결론 쓰는 법' 참조: 'lawful' | 'unlawful' | 'undetermined' | 'other'",
      "holding_reason": "'requirements_met' | 'no_transaction' | 'wrong_provision' | 'no_relation' | 'not_specific_corp' | 'offering_excluded' | 'no_gain' | 'below_threshold' | 'gain_method' | 'period' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지, 파기환송이면 그 사실을 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

쟁점 나누는 법:
- 처분 부분(납세자·거래·귀속 단위)마다 결론이 다르면 쟁점을 나눈다. 예: 다자간 합병에서 합병당사법인별 이익, 2004. 1. 1. 전·후 거래분, 주식가액이 음수에서 0원이 되기까지의 부분과 0원을 넘는 부분.
- 같은 처분 부분에 대한 여러 상고이유는 한 쟁점으로 합치고 최종 방향을 쓴다. 'other' 쟁점(평가·절차 등)은 따로 둔다.

결론 쓰는 법(holding):
- 그 쟁점에서 다투어진 처분 부분이 해당 규정의 과세요건을 충족해 적법하다는 방향이면 'lawful', 충족하지 못해 위법하다는 방향이면 'unlawful'. 파기환송은 대법원이 선언한 법리의 방향으로 쓰고 holding_note에 파기환송이라고 적는다.
- 과세관청의 이익 산정방법·적용 조문이 허용되지 않는다고 본 경우 그 방법으로 한 처분 부분은 'unlawful'(환송 후 정당세액을 다시 계산하게 되더라도). 과세 자체는 유지되고 세액만 일부 줄어드는 경우, 줄어드는 부분과 유지되는 부분을 위 규칙대로 쟁점으로 나누거나, 나눌 수 없으면 과세요건 충족 여부로 쓰고 holding_note에 적는다.
- 대법원이 특정 요건 사실(예: 간주모집 해당 여부)을 원심이 심리하지 않았다는 이유로 파기환송하여 결론이 그 사실에 달려 있으면 'undetermined'.
- 경정청구 거부처분 사건은 '신고·과세가 유지되는 것이 적법한가'로 쓴다.

주의:
- 사실 필드는 판결(대법원, 또는 대법원이 그대로 받아들인 원심)이 인정한 것만 적는다. 당사자 주장, 과세관청의 전제일 뿐 판결이 확정하지 않은 것은 null.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 금액·비율·날짜는 판결문에 적힌 숫자 그대로(원 단위 정수, 비율은 % 숫자).
- event_date가 판결문에 없으면 null로 두고 지어내지 않는다(변환 스크립트가 구 법 표기로 버전을 고른다).
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
