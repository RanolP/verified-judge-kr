# 판례 구조화 추출 지침 (납세고지의 방식과 하자: 구 국세징수법 제9조, 현행 국세징수법 제6조)

목적: 대법원 판결을 읽고 '납세고지(납부고지)의 절차·형식상 하자 때문에 그 부과처분(또는 징수처분)이 위법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

kind 'notice'의 범위: 납세고지서(부과고지·징수고지, 국세환급금 환수고지 포함)의 **발부 여부, 기재사항, 첨부서류, 납세의무자 표시, 납부기한** 등 방식의 하자가 그 처분의 위법 여부를 좌우하는 쟁점.
지방세 납세고지서라도 판결이 같은 법리(기재사항 누락·하자의 치유)로 판단했으면 'notice'로 적는다.
다음은 kind 'other': 송달의 적법 여부(주소·수령인·공시송달), 결손처분 취소 통지·독촉·압류 통지 등 납세고지서가 아닌 통지, 과세예고통지·과세전적부심사 누락, 실체 쟁점(세액·과세요건), 제척기간, 소송요건·원고적격, 처분사유 변경.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세징수법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'notice' | 'other'",
      "event_date": "다투는 납세고지서의 고지일(발부일·처분일) YYYY-MM-DD 또는 null",
      "accrual_date": "그 국세의 납세의무 성립일을 판결문에서 알 수 있으면(상속개시일, 증여일, 과세기간 종료일 등 국세기본법 제21조 기준) YYYY-MM-DD, 아니면 null",
      "due_date": "고지서에 적힌 납부기한 YYYY-MM-DD 또는 null",
      "document_issued": "서면 납세고지서(명칭이 달라도 세액 등을 적어 납세자에게 보낸 서면 포함)가 발부되었는가: true | false | null",
      "year_stated": "과세연도(과세기간)가 적혔는가: true | false | null",
      "item_stated": "세목이 적혔는가: true | false | null",
      "amount_stated": "세액이 적혔는가: true | false | null",
      "basis_stated": "세액의 산출근거가 그 과세처분에 관하여 적혔는가(판결이 '산출근거가 기재되지 않았다'고 인정하면 false, '산출근거를 기재하였다'고 인정하면 true): true | false | null",
      "base_stated": "과세표준이 적혔는가: true | false | null",
      "rate_stated": "세율이 적혔는가: true | false | null",
      "due_stated": "납부기한이 적혔는가: true | false | null",
      "place_stated": "납부장소가 적혔는가: true | false | null",
      "special_items_met": "개별 세법령이 그 납세고지서에 따로 요구하는 기재·첨부(상속세·증여세·법인세·소득세의 과세표준과 세액의 계산명세서, 자산소득합산 내용 부기, 농어촌특별세 과세표준 표시, 지방세의 근거 법령 등)를 갖추었는가: true | false | null(그런 요구가 쟁점이 아니면 null)",
      "separately_stated": "하나의 고지서로 여러 과세처분(여러 세목, 별개 과세단위, 본세와 가산세, 여러 종류의 가산세)을 함께 고지한 경우 과세처분별로 세액과 산출근거가 구분되어 적혔는가: true | false | null(하나의 처분뿐이면 null)",
      "per_person_amount": "공동상속인 등 여러 납세의무자에게 고지한 경우 납세의무자별로 나눈 세액(금액)이 어디에 적혔는가: 'in_notice'(고지서 본문) | 'attached'(고지서에 첨부된 명세서 등) | 'separate'(고지서와 같은 무렵 따로 통지한 서면) | 'none'(총세액과 지분·비율만 있고 개인별 금액은 어디에도 없음) | null(해당 없음)",
      "taxpayer_identifiable": "고지서의 납세의무자 표시가 쟁점이면, 그 표시로 납세의무자의 동일성을 식별할 수 있다고 판결이 보았는가: true | false | null",
      "prior_doc_given": "과세관청이 처분에 앞서(또는 고지서와 함께) 과세예고통지서·결정전통지서·세무조사결과통지서 등 서면을 납세자에게 교부한 사실이 인정되는가(인정할 자료가 없다고 하면 false): true | false | null",
      "prior_doc_complete": "그 사전 서면에 고지서에서 빠진 사항이 제대로 적혀 있었다고 판결이 인정했는가: true | false | null",
      "posture": "하자를 다투는 소송상 지위: 'revocation'(그 고지에 의한 처분 자체의 취소를 구함) | 'nullity'(무효확인을 구하거나, 하자가 당연무효 사유인지만 문제됨) | 'prior_disposition'(이 사건 처분이 아니라 이미 확정되었거나 증액경정에 흡수된 당초 처분의 고지 하자를 들어 다툼) | null",
      "recovery": "국세환급금 환수(초과환급금 반환)를 구하는 고지인가: true | false | null",
      "recovery_clear": "recovery가 true일 때, 고지서 문언으로 환수처분이라는 점과 환수 사유를 알 수 있다고 판결이 보았는가: true | false | null",
      "late_penalty_only": "납세고지서의 납부기한이 지난 뒤의 납부지연가산세(원천징수 등 납부지연가산세 포함)만을 고지서 없이 징수한 것이 쟁점인가: true | false | null",
      "holding": "대법원 판단이 '납세고지의 방식·하자를 이유로는 처분이 취소되거나 무효로 되지 않는다'이면 'lawful', '그 하자 때문에 처분이 위법(취소 대상 또는 무효)'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'no_defect' | 'item_omitted' | 'not_separated' | 'per_person_unspecified' | 'due_date' | 'taxpayer_unidentified' | 'cured' | 'not_void' | 'prior_disposition' | 'recovery' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- `*_stated` 필드는 고지서 본문 또는 **고지서에 첨부된 서류**에 적혔는지를 본다. 처분에 앞서 따로 보낸 서면은 `prior_doc_*`에만 적는다.
- 판결(원심 인정 사실 포함)이 "과세표준, 세율, 세액 등을 기재한 고지서"라고 인정하면 해당 필드를 true로, "세율의 기재가 누락"이라고 인정하면 false로 적는다. 판결이 말하지 않은 항목은 null. 추측해서 채우지 않는다.
- 한 판결에서 처분·세목별로 결론이 다르면(예: 본세는 적법, 가산세는 위법) 쟁점을 나눈다.
- 납세자가 사실상 산출근거를 알고 있었다는 사정은 `prior_doc_*`가 아니다. holding_note에만 적는다.
- holding은 납세고지 하자 쟁점의 결론만 적는다. 같은 판결이 다른 이유(실체 위법 등)로 파기했더라도 이 쟁점에 관한 판단만 본다.
- 판결이 하자 유무를 판단하지 않고 소송상 이유(확정된 당초 처분, 승계 부정)로 주장을 배척했으면 사실 필드는 인정된 것만 적고 posture를 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
