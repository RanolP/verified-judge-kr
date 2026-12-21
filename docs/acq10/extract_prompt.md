# 판례 구조화 추출 지침 (취득세 과세표준: 지방세법 제10조~제10조의6·시행령 제18조, 구 지방세법 제111조·구 시행령 제82조의2·제82조의3)

목적: 대법원 판결을 읽고 '취득세(같은 과세표준을 쓰는 등록세·농어촌특별세 포함) 과세표준을 무엇으로, 어디까지 잡아야 하는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측으로 채우지 않는다.

다루는 쟁점은 두 가지다.

- `method`: 처분(또는 다투어지는 신고)이 과세표준으로 삼은 가액의 **종류**가 옳은가. 사실상의 취득가격을 쓸 수 있는 취득인가(판결문·법인장부, 국가 등으로부터 취득, 공매, 부동산거래신고·검증), 신고가액·시가표준액에 의할 것인가, 무상취득·과점주주 간주취득·연부취득의 과세표준, 시가표준액에 어느 연도 공시가격을 쓰는가.
- `scope`: 사실상의 취득가격(취득가격)에 특정 **비용**이 들어가는가(공사비, 건설자금이자, 수수료·용역비, 조경·부대시설 설치비, 분양·판매비용, 지목변경에 든 비용 등).

그 밖은 `other`: 취득세 납세의무의 성립·취득시기·납세의무자(사실상 취득, 과점주주 해당 여부, 실질귀속), 과세대상 물건 해당 여부(구축물·시설물·회원권인지), 비과세·감면·중과세율, 재산세·종합토지세·종합부동산세, 토지등급·개별공시지가 결정 자체의 하자, 신고·경정청구·제소기간 등 절차, 과세표준 산정 대상 물건의 수량·면적만 다투는 쟁점.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 일부파기 | 기타",
  "law_version": {
    "law_explicit": "'구 지방세법(… 법률 제N호로 개정되기 전의 것)' 문자열 또는 null (지방세법 본법에 관한 표기만)",
    "law_promulgation_no": "그 법률 공포번호 숫자 또는 null",
    "decree_explicit": "'구 지방세법 시행령(… 대통령령 제N호로 개정되기 전의 것)' 문자열 또는 null (취득가격 범위·입증 조문에 붙은 표기)",
    "decree_promulgation_no": "그 대통령령 공포번호 숫자 또는 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'method' | 'scope' | 'other'",
      "event_date": "취득일(취득시기: 잔금지급일·등기일·사용승인일·과점주주가 된 날 등) YYYY-MM-DD 또는 null",
      "acq_type": "'onerous'(매매 등 유상승계) | 'exchange'(교환) | 'gratuitous'(증여·기부·합병 등 무상취득. 법원이 무상취득으로 본 경우 포함) | 'inheritance'(상속) | 'original'(신축·증축·매립 등 원시취득) | 'deemed_shareholder'(과점주주 간주취득) | 'deemed_change'(지목변경·종류변경·개수 등 간주취득) | null",
      "acquirer_is_corp": "취득자가 법인인가: true | false | null",
      "installment": "연부취득인가: true | false | null",

      "basis_used": "[method] 처분(다투어지는 신고)이 과세표준으로 삼은 가액: 'actual'(사실상의 취득가격: 과세관청이 계약서·판결·장부·조사로 인정한 실제 거래가격·장부가액 포함) | 'reported'(취득자가 신고한 가액 그대로) | 'standard'(시가표준액) | 'appraisal'(감정가액·매매사례가액 등 시가, 시가인정액) | 'corp_book_total'(과점주주: 법인 결산서·장부상 자산총액에 지분을 곱한 금액) | 'installment_amount'(연부금액) | 'non_actual'(납세자가 주장하는 사실상의 취득가격을 쓰지 않았다는 점만 드러남) | null",
      "proof_source": "[method] 사실상의 취득가격(처분이 쓴 가격, 또는 납세자가 과세표준으로 삼아야 한다고 주장하는 가격)을 뒷받침하는 자료·취득 경위: 'state'(국가·지방자치단체·지방자치단체조합으로부터 취득) | 'import'(외국으로부터 수입) | 'auction'(공매) | 'judgment'(민사·행정소송 확정판결문) | 'settlement'(재판상 화해·조정·포기·인낙·의제자백) | 'corp_books'(법인이 작성한 원장·보조장·출납전표·결산서) | 'certified_contract'(공정증서, 검인계약서, 국가·공공단체에 제출된 계약서 등 1995년까지의 구법 증서) | 'transaction_report'(부동산거래신고한 가액 그 자체) | 'tax_notice_or_investigation'(세무서장 통보·과세관청 실지조사·거래신고 조사로 밝혀진, 신고가액과 다른 가격) | 'other_evidence'(그 밖의 계약서·감면신청서·당사자 주장 등) | 'none' | null",
      "transaction_report_filed": "[method] 부동산거래신고(부동산거래신고법)를 했는가: true | false | null",
      "report_verified": "[method] 그 신고가액이 부동산거래가격 검증체계로 검증되었는가: true | false | null (실지조사로 다른 가격을 밝힌 것은 검증이 아니다)",
      "simple_exchange": "[method] 취득 원인이 교환이고, 시가감정과 감정가 차액 정산 없이 당사자 합의로 가액 차이만 정한 단순교환인가: true | false | null",
      "unfair_related_party": "[method] 소득세법 제101조 제1항·법인세법 제52조 제1항의 부당행위계산 거래로 인한 취득인가: true | false | null",
      "actual_unverifiable": "[method] 사실상의 취득가격을 확인할 수 없거나 시가인정액을 산정하기 어렵다고 인정되었는가: true | false | null",
      "reported_value": "[method] 취득자가 신고한 과세표준(원, 정수) 또는 null",
      "standard_value": "[method] 시가표준액(원, 정수) 또는 null",
      "actual_value": "[method] 처분이 썼거나 납세자가 주장하는 사실상의 취득가격(원, 정수) 또는 null",
      "price_noticed_at_acq": "[method] 취득일 현재 그 해 개별공시지가(개별·공동주택가격)가 결정·공시되어 있었는가: true | false | null",
      "price_year_used": "[method] 처분이 시가표준액에 쓴 공시가격: 'current'(취득한 해) | 'prior'(직전 연도) | null",

      "cost_item": "[scope] 시행령이 이름을 든 항목이면: 'construction_interest'(건설자금이자) | 'late_fee_installment_interest'(연체료·할부이자·연부이자) | 'brokerage'(소개수수료·중개보수) | 'mandatory_charge'(농지보전부담금·대체산림자원조성비 등 법령상 의무 부담금) | 'debt_assumed'(취득자 조건 부담액·채무인수액) | 'bond_loss'(국민주택채권 매각차손) | 'attached_fixture'(붙박이 가구·가전 등 건축물에 부착·일체인 설비 설치비) | 'landscape'(정원·조경·부속시설물 조성·설치비) | 'advertising_sales'(광고선전비 등 판매비용) | 'utility_share'(전기·가스·열 이용자 분담금) | 'relocation_compensation'(이주비·지장물 보상금 등 별개 권리에 관한 보상) | 'vat'(부가가치세) | 'discount'(일시급 등 할인액) | 'other' | null. 여러 항목이 섞였으면 'other'.",
      "cost_relation": "[scope] 판결(대법원, 또는 대법원이 수긍한 원심)이 인정한 그 비용과 과세물건의 관계: 'object'(당해 물건 자체의 대가·공사비: 매매대금, 도급 공사대금) | 'attached'(당해 물건에 부합·부수되어 일체를 이루는 시설물의 설치비) | 'necessary'(당해 물건 취득에 필요불가결한 준비·수반행위나 취득절차의 비용: 설계·인허가·진입로·복구비·취득자금 이자·취득 관련 관리비 등) | 'other_object'(취득 대상이 아닌 별개의 물건·권리에 관한 비용: 다른 사람에게 귀속되는 시설, 독립한 거래 객체, 과세물건이 아닌 토지 구성부분, 철거된 임시시설 등) | 'sale'(취득이 아니라 분양·판매·사업 운영을 위한 비용) | 'unclear'(내용이 심리되지 않아 파기환송 등) | null",
      "cost_before_acq": "[scope] 그 비용의 지급원인이 취득시기 이전에 발생·확정되었는가: true | false | null",
      "disposition_includes": "[scope] 다투어지는 처분(또는 신고)이 그 비용을 과세표준에 넣었는가: true | false | null",

      "holding": "대법원 판단에 따를 때 그 쟁점에 관한 처분(다투어지는 신고·거부처분의 대상인 과세표준)이 적법이면 'lawful', 위법이면 'unlawful', 심리미진 등으로 정해지지 않았으면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'actual_price_applicable' | 'actual_price_not_applicable' | 'standard_value' | 'deemed_base' | 'cost_included' | 'cost_excluded' | 'remand' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에서 결론이 다른 비용 항목·처분은 쟁점을 나눈다. 같은 결론·같은 성격의 비용은 한 쟁점으로 묶는다.
- `kind`가 `other`인 쟁점도 summary·holding·holding_note는 적고, 나머지 사실 필드는 null로 둔다.
- `method` 쟁점에서는 `cost_*`·`disposition_includes`를 null로, `scope` 쟁점에서는 `basis_used`~`price_year_used`를 null로 둔다(`acq_type`, `acquirer_is_corp`, `event_date`는 둘 다 채운다).
- `proof_source`는 '과세관청이 사실상의 취득가격으로 삼은 가격'이 있으면 그 가격의 출처, 없으면 납세자가 과세표준이라고 주장하는 가격의 출처다. 거래신고를 했더라도 처분이 쓴 가격이 조사·통보로 밝혀진 다른 가격이면 `tax_notice_or_investigation`이고, `transaction_report_filed`는 따로 true로 적는다.
- `cost_relation`은 결론(포함·불포함)이 아니라 법원이 인정한 비용의 성격이다. 법원이 성격을 판단하지 않았으면 null, 심리가 부족하다고 했으면 `unclear`.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 금액은 쉼표 없는 정수.
- 판결이 적용 법령을 '구 지방세법(… 개정되기 전의 것)'으로 적었으면 `law_version`에 그대로 옮긴다. 여러 개면 과세표준 조문(제111조, 제10조)에 붙은 것을 쓴다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
