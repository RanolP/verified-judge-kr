# 판례 구조화 추출 지침 (배당소득·의제배당: 소득세법 제17조, 법인세법 제16조, 소득세법 시행령 제27조, 구 소득세법 제18조·제26조)

목적: 대법원 판결을 읽고 '그 소득이 배당소득(의제배당 포함)에 해당하여 그 과세처분(종합소득세·법인세 부과, 배당소득세 원천징수, 경정청구 거부)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.

kind 'other'로 두는 쟁점: 이자소득·사업소득·근로소득·기타소득 구분(docs/pit20), 법인세법상 소득처분(인정배당·인정상여, 소득금액변동통지; docs/cit67),
손금불산입·접대비 등 법인세 손금, 청산소득, 가산세, 제척기간, 중복처분·처분사유 변경 같은 절차, 위헌 주장만 다룬 쟁점, 자산소득 합산, 증여의제, 주식의 양도 해당 여부(외국법인 국내원천소득 등).
참조조문에 '구 소득세법 제17조'(1995년 전에는 이자소득 조문)나 '구 법인세법 제16조'(1998년 전에는 손금불산입 조문)가 있더라도 배당과 무관하면 kind 'other'다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "배당 쟁점에 적용한 '구 소득세법(… 법률 제N호로 개정되기 전의 것)' 또는 '구 법인세법(…)' 문자열. 없으면 null", "law_name": "'소득세법' | '법인세법' | null", "law_promulgation_no": "그 표기의 법률 공포번호 숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'dividend'(배당소득·의제배당 해당 여부나 그 금액 산정이 결론을 좌우) | 'other'",
      "event_date": "배당·의제배당 사유가 생긴 날: 배당 지급·귀속일, 주식 소각·감자 결의일, 자본전입 결의일, 합병·분할 등기일, 잔여재산 분배일. 'YYYY-MM-DD', 날짜를 모르면 'YYYY-MM' 또는 귀속연도 'YYYY', 전혀 없으면 null",
      "event": "'profit'(이익·잉여금의 배당·분배. 법인 이익이 출자자에게 사실상 귀속된 것을 배당으로 본 경우 포함) | 'reduction'(주식 소각·자본감소·퇴사·탈퇴·출자감소. 주식을 발행법인에 판 것이 소각·감자인지 다투는 경우 포함) | 'capitalization'(잉여금 자본전입으로 받은 무상주) | 'treasury_allot'(자본전입 때 법인이 보유한 자기주식 몫의 무상주를 다른 주주가 더 배정받은 것) | 'liquidation'(해산 잔여재산 분배) | 'merger'(합병으로 받은 합병대가) | 'division'(분할·분할합병으로 받은 분할대가) | 'other' | null",
      "recipient_is_equity_holder": "그 금액을 받은(귀속된) 자가 그 법인의 주주·사원·출자자인가: true | false | null",
      "formal_distribution": "event가 profit일 때 주주총회·이사회의 배당 결의 등 상법상 배당 절차를 거쳐 지급되었는가: true | false | null",
      "attributed": "event가 profit일 때 법인의 이익·자금이 그 출자자에게 확정적으로 귀속(현실귀속)되었다고 판결이 인정했는가: true | false | null",
      "form_sale": "event가 reduction일 때 거래의 외형이 주주가 발행법인에 주식을 매도(양도)하는 계약이었는가: true | false | null",
      "issuer_cancelled": "form_sale이 true일 때 발행법인이 그 주식을 실제로 소각(자본감소)했는가: true | false | null",
      "cancel_purpose": "form_sale이 true일 때 발행법인의 그 주식 취득이 소각·출자금 환급을 목적으로 한 것이라고 판결이 인정했는가(거래 전체 과정에 대한 판단): true | false | null",
      "received_amount": "주주가 그 사유로 취득한 금전·재산 가액(원화, 정수). 판결에 금액이 없으면 null",
      "acquisition_cost": "그 주식·출자를 취득하기 위하여 소요된 금액(원화, 정수). 없으면 null",
      "gain_found": "금액이 없을 때: 취득한 금전·재산 가액이 주식 취득에 소요된 금액을 넘는다고 판결이 인정하거나 전제했는가(원화 기준): true | false | null",
      "source": "event가 capitalization·treasury_allot일 때 자본에 전입한 재원: 'earned'(이익잉여금·이익준비금·임의적립금) | 'capital_reserve'(주식발행초과금·감자차익 등 일반 자본준비금) | 'treasury_cancel_gain'(자기주식소각익) | 'reorg_gain'(합병평가차익·분할평가차익) | 'revaluation_other'(자산재평가법 재평가적립금 중 토지분이 아닌 것) | 'revaluation_land'(재평가적립금 중 자산재평가법 제13조 제1항 제1호 토지의 재평가차액 상당액) | 'revaluation_mixed'(토지분과 기타자산분이 섞인 재평가적립금의 일부를 전입) | 'revaluation_unspecified'(재평가적립금이지만 판결이 토지분 여부를 밝히지 않음) | 'other' | null",
      "reserve_exclusion_met": "source가 treasury_cancel_gain·reorg_gain일 때 법령이 정한 의제배당 제외 요건(소각일부터 2년 경과 후 전입, 시가가 취득가액 이하, 대통령령이 정하는 합병평가차익등이 아님 등)을 충족하는가: true | false | null",
      "reval_eligible_corp": "source가 재평가적립금이고 자본전입 결의가 1991~1994년일 때 그 법인이 '대통령령이 정하는 법인'(구 소득세법 제26조 제1항 제2호 단서)인가: true | false | null",
      "treasury_held": "event가 treasury_allot일 때 자본전입 당시 법인이 자기주식(자기출자지분)을 보유했는가: true | false | null",
      "allotted_shares": "그 주주가 실제 배정받은 무상주 수(정수) 또는 null",
      "pro_rata_shares": "자기주식을 포함한 전체 주식 수에 비례해 배정했다면 그 주주가 받았을 무상주 수(정수) 또는 null",
      "excess_allotted": "주식 수가 없을 때: 그 주주가 자기 지분비율을 넘는 무상주를 배정받았다고 판결이 인정했는가: true | false | null",
      "stock_valuation": "대가로 받은 주식의 가액을 처분이 무엇으로 평가했는가: 'par'(액면가액·출자금액) | 'market'(취득 당시 시가) | 'old_cost'(종전 주식의 취득가액) | 'other' | null(주식을 받지 않았거나 평가 방법이 쟁점이 아님)",
      "qualified_reorg": "event가 merger·division일 때 법인세법 제44조·제46조의 과세이연 요건(1년 이상 사업 영위 법인 간, 대가 중 주식 95%·80% 이상 등)을 갖추었는가: true | false | null",
      "market_above_par": "대가로 받은 주식의 취득 당시 시가가 액면가액보다 큰가: true | false | null",
      "bonus_source": "소각·감소·소멸한 주식에 과거 자본전입으로 받은 무상주가 들어 있어 그 취득가액이 쟁점일 때, 그 무상주의 재원(source와 같은 값) 또는 null",
      "bonus_date": "그 무상주를 받은 자본전입일 'YYYY-MM-DD' | 'YYYY' | null",
      "bonus_untaxed_at_receipt": "그 무상주가 받을 당시 의제배당 과세대상에서 제외되었다고 판결이 인정했는가: true | false | null",
      "bonus_par_in_cost": "처분이 그 무상주의 액면가액을 '주식을 취득하기 위하여 소요된 금액'에 넣어 계산했는가(넣었으면 true, 뺐으면 false): true | false | null",
      "org_change": "event가 liquidation일 때 해산이 상법 등 법률에 따른 조직변경에 따른 것인가: true | false | null",
      "holding": "대법원 판단이 '배당소득(의제배당)으로 본 과세처분이 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다. 이 쟁점에 대한 판단만 쓴다(같은 처분이 다른 쟁점 때문에 취소되어도 이 쟁점의 판단을 쓴다).",
      "holding_reason": "'is_dividend' | 'not_dividend' | 'amount' | 'valuation' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 배당 쟁점이 여럿이고 결론이나 사유(event)가 다르면 쟁점을 나눈다. 배당과 무관한 쟁점도 kind 'other'로 한 줄씩 남긴다(사실 필드는 null).
- 사실 필드에는 판결(원심 인정 사실 포함)이 인정·부정한 사실이나 하위 요건 판단만 적는다. 결론(배당소득 해당, 처분 적법)을 사실 필드에 옮기지 않는다.
- 과세관청이 주주의 양도소득이 아니라 의제배당이라고 본 사안은 event 'reduction'이고 form_sale true다.
- 법인세법에 따라 '배당으로 소득처분'된 금액 자체의 당부(귀속 불분명에 따른 대표자 인정상여 등)는 kind 'other'다. 다만 법인의 이익이 특정 출자자에게 실제로 귀속된 것을 배당소득(구 소득세법 제18조 제1항 제1호, 현행 제17조 제1항 제1호)으로 볼 수 있는지를 판단한 쟁점은 'dividend', event 'profit'이다.
- 주주가 법인(법인세법 제16조, 구 법인세법 제19조)인 경우도 같은 필드로 적는다.
- 외화로 투자한 경우에도 금액과 gain_found는 판결이 인정한 원화 기준으로 적는다.
- 금액은 판결문에 그 주주에 대한 숫자가 있을 때만 적는다. 계산해서 만들지 않는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
