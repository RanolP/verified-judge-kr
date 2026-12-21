# 판례 구조화 추출 지침 (세무조사 절차·과세전적부심사: 국세기본법 제81조의4, 제81조의6, 제81조의7, 제81조의15와 그 구 조문)

목적: 대법원 판결을 읽고 '세무조사 절차(재조사 금지, 조사권 남용, 조사대상 선정, 사전통지)나 과세전적부심사 절차를 어겼다는 이유로 과세처분이 위법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
이 절차 쟁점과 무관한 쟁점(실체 과세요건, 세액 계산, 신의칙, 세무조사결정의 처분성 같은 소송요건, 가산세 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세기본법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "그 표기의 국세기본법 개정 법률 번호(숫자) 또는 null. 다른 법령의 번호는 적지 않는다."},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'reaudit'(재조사·중복조사 금지) | 'selection'(세무조사 대상 선정사유) | 'abuse'(조사권 남용: 다른 목적의 조사) | 'prenotice'(세무조사 사전통지) | 'prereview'(과세전적부심사·과세예고통지) | 'other'",
      "event_date": "reaudit·selection·abuse·prenotice: 문제된(나중) 세무조사 개시일. prereview: 세무조사결과통지·과세예고통지일(통지가 없었으면 처분일). YYYY-MM-DD. 달만 나오면 그 달 1일로 적고 note에 밝힌다. 개시일이 없으면 판결문에 나오는 그 절차의 가장 가까운 날짜(사전통지서 발송일, 종전 조사일 등), 그것도 없으면 null.",

      "prior_audit": "[reaudit] 종전에 같은 납세자에 대하여 세무조사(질문·검사로 과세자료를 수집하는 행위)가 실제로 있었다고 법원이 보았는가: true | false | null. 신고 내용만으로 한 결정, 사전통지만 하고 조사에 나아가지 않은 것처럼 법원이 조사가 아니라고 본 것은 false.",
      "same_item": "[reaudit] 종전 조사와 나중 조사(쟁점 처분 부분)의 세목이 같은가: true | false | null",
      "same_period": "[reaudit] 과세기간(사업연도)이 같은가: true | false | null",
      "field_audit": "[reaudit] 나중 절차가 실지조사(질문·검사)인가: true | 실지조사 없이 기존 자료만으로 다시 경정·부과한 것이면 false | null",
      "based_on_reaudit": "[reaudit] 다투는 처분(부분)이 나중 조사로 얻은 과세자료에 기초했는가: true | 나중 조사와 무관하게 이루어진 것이라고 법원이 보았으면 false | null",
      "material": "[reaudit] 나중 조사 착수 당시 조세탈루 혐의를 뒷받침한다는 자료(탈세제보, 감사 지적, 다른 조사 자료 등)가 과세관청에 있었는가: true | false | null",
      "material_objective": "[reaudit] 그 자료가 객관성과 합리성이 있어 탈루 개연성이 상당한 정도로 인정된다고 법원이 보았는가: true | false | null",
      "material_new": "[reaudit] 그 자료가 종전 세무조사에서 이미 조사된 자료가 아니라 새로 얻은 자료인가: true | 종전 조사 자료뿐이면 false | null",
      "counterparty": "[reaudit] 거래상대방에 대한 조사가 필요한 경우라고 법원이 인정했는가: true | false | null",
      "multi_period": "[reaudit] 2 이상의 사업연도(과세기간)와 관련하여 잘못이 있는 경우라고 인정했는가: true | false | null",
      "reaudit_decision": "[reaudit·prenotice·prereview] 불복절차나 과세전적부심사의 재조사 결정에 따라(그 결정 범위 안에서) 한 조사인가: true | false | null",
      "bribe": "[reaudit·selection] 납세자가 세무공무원에게 직무와 관련하여 금품을 제공·알선했는가: true | false | null",
      "partial_audit": "[reaudit] 종전 조사가 부분조사였고 나중 조사는 거기에 포함되지 않은 부분에 대한 것인가: true | false | null",
      "sweep": "[reaudit] 부동산투기·매점매석·무자료거래 등 경제질서 교란 탈세 혐의자에 대한 일제조사인가: true | false | null",
      "data_processing": "[reaudit] 각종 과세자료의 처리를 위한 재조사라고 법원이 인정했는가: true | false | null",
      "data_from_outside": "[reaudit] 그 과세자료가 과세관청 외의 기관이 직무상 작성·취득하여 과세관청에 제공한 자료인가: true | false | null",
      "refund_check": "[reaudit] 국세환급금 결정을 위한 확인조사인가: true | false | null",
      "criminal_material": "[reaudit] 조세범칙행위 혐의를 인정할 만한 명백한 자료가 있다고 인정했는가: true | false | null",

      "other_purpose": "[abuse] 과세 목적이 아닌 다른 목적(제3자의 분쟁 해결 압박 등)을 위한 세무조사라고 법원이 인정했는가: true | false | null",

      "non_compliance": "[selection] 납세자가 신고, 세금계산서·계산서·지급명세서 작성·제출 등 납세협력의무를 이행하지 않았는가: true | false | null",
      "false_transaction": "[selection] 무자료거래, 위장·가공거래 등 거래 내용이 사실과 다른 혐의가 있었는가: true | false | null",
      "specific_tip": "[selection] 납세자에 대한 구체적인 탈세제보가 있었는가: true | false | null",
      "clear_error": "[selection] 신고 내용에 탈루나 오류의 혐의를 인정할 만한 명백한 자료가 있었는가: true | false | null",
      "dishonest_analysis": "[selection] 국세청장의 성실도 분석 결과 불성실 혐의가 인정되었는가: true | false | null",
      "long_unaudited": "[selection] 4과세기간(사업연도) 이상 같은 세목의 세무조사를 받지 않아 신고 적정성을 검증할 필요가 있는 경우인가: true | false | null",
      "random_sample": "[selection] 무작위추출 표본조사 대상으로 선정되었는가: true | false | null",
      "assessed_tax": "[selection] 과세관청의 조사결정으로 과세표준과 세액이 확정되는 세목(상속세·증여세 등)의 결정을 위한 조사인가: true | false | null",

      "prenotice_given": "[prenotice] 세무조사 사전통지를 했는가: true | false | null",
      "prenotice_date": "[prenotice] 사전통지일 YYYY-MM-DD 또는 null (조사 개시일은 event_date)",
      "criminal_audit": "[prenotice] 조세범칙사건 조사인가: true | false | null",
      "evidence_risk": "[prenotice] 사전통지하면 증거인멸 등으로 조사 목적을 달성할 수 없다고 인정되는 경우인가: true | false | null",

      "notice_given": "[prereview] 세무조사결과통지 또는 과세예고통지가 있었는가: true | false | null",
      "requested": "[prereview] 납세자가 과세전적부심사를 청구했는가: true | false | null",
      "decided_before": "[prereview] 과세처분 전에 그 청구에 대한 결정이 있었는가: true | false | null",
      "early_collection": "[prereview] 처분 당시 납기 전(납부기한 전) 징수 사유나 수시부과 사유가 있었다고 법원이 인정했는가: true | false | null",
      "criminal_case": "[prereview] 조세범칙사건으로 조사(2010년까지)했거나 조세범 처벌법 위반으로 고발·통고처분했는가: true | false | null",
      "criminal_related": "[prereview] 그 고발·통고처분이 다투는 세목·세액과 관련 있는가: true | false | null",
      "limitation_end_date": "[prereview] 판결문에 나오는 국세부과 제척기간 만료일 YYYY-MM-DD 또는 null",
      "mutual_agreement": "[prereview] 조세조약 상대국이 상호합의절차 개시를 요청한 경우인가: true | false | null",
      "early_decision": "[prereview] 납세자가 조기결정(통지 내용대로 결정·경정)을 신청했는가: true | false | null",
      "tax_amount": "[prereview] 고지하려는(고지한) 세액, 원 단위 정수 또는 null",
      "notice_exempt": "[prereview] 과세예고통지 의무의 법정 제외 사유(감사원 시정요구 전에 소명안내를 받은 경우, 기한후신고서 기재대로 결정하는 경우)에 해당한다고 인정했는가: true | false | null",

      "holding": "대법원 판단이 '이 절차 쟁점에 관하여 과세처분 적법'이면 'lawful', '위법(무효 포함)'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_reaudit' | 'reaudit_exception' | 'reaudit_no_exception' | 'unrelated_to_reaudit' | 'no_selection_ground' | 'selection_ground' | 'abuse' | 'prenotice' | 'prereview_violation' | 'prereview_excluded' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 대괄호 안 kind에 해당하는 필드만 채우고, 다른 kind의 필드는 null로 둔다. 한 처분에 절차 쟁점이 둘 이상이면(예: 재조사와 선정사유) kind별로 쟁점을 나눈다.
- 한 판결에서 처분 부분이나 과세기간에 따라 결론이 다르면 쟁점을 나눈다.
- 사실 필드에는 법원이 인정하거나 부정한 사실·하위 요건 판단만 적는다. "재조사가 허용된다", "처분이 위법하다" 같은 결론은 holding에만 적는다.
- 과세관청이 주장하지도 않았고 법원이 판단하지도 않은 사유는 null. 법원이 "인정할 수 없다"고 한 사유는 false.
- 세무조사결정·세무조사 자체의 취소를 구하는 사건에서 처분성만 판단했으면 kind 'other'. 세무조사결정이 재조사 금지 위반으로 위법한지 판단했으면 그 판단을 holding으로 쓰고 note에 "세무조사결정 취소 사건"이라고 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
