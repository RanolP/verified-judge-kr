# 판례 구조화 추출 지침 (납세의무의 성립·확정과 경정의 효력: 국세기본법 제21조, 제22조, 제22조의3·구 제22조의2)

목적: 대법원 판결을 읽고 '납세의무가 언제 성립·확정되었는가, 당초처분과 경정처분이 어떤 관계인가'가 결론을 좌우한 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.
아래 `dispute` 11가지에 들어가지 않는 쟁점(과세요건의 실체 판단, 부과제척기간·소멸시효, 경정청구 거부, 전심절차·제소기간, 납세고지서 기재, 가산세의 정당한 사유, 처분사유 변경, 증명책임 등)은 `kind: "other"`.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.
1990년대 이전 판결(구법)도 같은 지침으로 추출한다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 국세기본법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'accrual_fixing'(성립·확정 시기나 방식이 결론을 좌우: dispute 1~8) | 'correction'(당초처분과 경정처분의 관계가 결론을 좌우: dispute 9~11) | 'other'",
      "dispute": "아래 표의 값 하나 또는 null",
      "event_date": "다투는 처분일 YYYY-MM-DD(kind가 correction이면 경정처분일, 여러 번이면 마지막 증액경정일). 판결문에 없으면 null",

      "tax": "다투는 세액의 세목 유형. 'income'(소득세: 종합소득·근로소득 등. 양도소득 제외) | 'capital_gains'(양도소득세) | 'corp'(법인세) | 'vat'(부가가치세) | 'other_self'(특별소비세·개별소비세·주세·증권거래세·교육세·교통세처럼 신고로 확정되는 그 밖의 국세) | 'gov_assessed'(상속세·증여세처럼 정부가 결정하여 확정하는 국세, 신고납부 지방세가 아닌 부과 지방세) | 'withholding'(원천징수하는 소득세·법인세, 특별징수하는 주민세: 원천징수의무자의 납부의무) | 'stamp'(인지세) | 'penalty'(가산세) | 'surcharge'(가산금·중가산금) | null. 소득처분된 금액에 대해 소득 귀속자 본인에게 부과하는 종합소득세는 'income'이고, 법인의 원천징수분은 'withholding'이다.",
      "period_end": "tax가 income·capital_gains·corp·vat일 때 그 과세기간(사업연도) 종료일 YYYY-MM-DD. 귀속연도만 적혀 있으면 그 해 12-31(법인은 사업연도 말). 중간예납·예정신고기간분은 그 기간 종료일, 예정신고납부하는 양도소득세는 양도일이 속하는 달의 말일. 가산세는 그 본세의 과세기간 종료일. 없으면 null",
      "accrual_event_date": "tax가 gov_assessed·other_self·stamp일 때 조문이 정한 성립 사건일(상속개시일, 증여로 재산을 취득한 날, 과세문서 작성일, 반출일, 매매거래 확정일 등). tax가 surcharge이면 납부고지에서 정한 납부기한의 다음 날. 없으면 null",
      "payment_date": "tax가 withholding일 때 원천징수 대상 소득금액·수입금액을 실제로 지급한 날(여러 날이면 가장 늦은 날, 연도만 있으면 그 해 12-31). 없으면 null",
      "paid": "tax가 withholding일 때 그 금액을 실제로 지급한 사실이 인정되는가: true | false | null",
      "deemed_by_notice": "tax가 withholding일 때, 과세관청의 소득처분과 소득금액변동통지로 지급이 의제되는 사안인가(실제 지급일이 아니라 통지로 원천징수의무가 생기는 사안): true | false | null",
      "notice_received_date": "원천징수의무자(법인)가 소득금액변동통지서를 받은 날(법인이 스스로 소득처분하여 신고한 경우는 그 신고일). 없으면 null",
      "notice_valid": "그 법인에 대한 소득금액변동통지가 적법하게 송달되었고 그 뒤 취소·철회되지 않았는가: true | false(송달되지 않았거나 취소·철회·정정으로 없어짐) | null",
      "returned": "다투는 세액을 납세자가 과세표준·세액으로 신고하였는가(예정신고·수정신고 포함. 무신고이거나, 다투는 세액이 정부의 결정·경정으로 생긴 것이면 false): true | false | null",
      "return_date": "그 신고일 YYYY-MM-DD 또는 null",
      "assessment_date": "다투는 세액을 정부가 결정·경정하여 고지한 날(부과처분일) YYYY-MM-DD. 다투는 세액이 신고로 정해진 것이면 null",

      "ref_date": "dispute별 기준일(아래 표) YYYY-MM-DD 또는 null",
      "claim_filed": "dispute가 insolvency일 때 과세관청이 그 조세채권을 정리채권·회생채권으로 (기한 안에) 신고하였는가: true | false | null",
      "legal_due_date": "dispute가 insolvency이고 세목이 원천징수하는 조세·부가가치세·특별(개별)소비세·주세·교통세 또는 특별징수 지방세일 때, 개별 세법이 정한 법정납부기한(과세관청이 고지서로 지정한 납부기한이 아님). 여러 개면 가장 늦은 날. 없으면 null",
      "notice_same_as_return": "dispute가 notice_nature일 때 납세고지한 세액이 납세자가 신고한 세액 그대로인가(정부의 결정·경정 없이 미납 신고세액을 고지): true | false(신고가 없거나 신고와 다른 세액을 결정·경정하여 고지) | null",
      "prior_void": "dispute가 contest_in_collection일 때 징수처분에 앞선 확정행위(소득금액변동통지, 부과처분)에 당연무효 사유가 있다고 인정되는가: true | false | null",
      "notice_to_corp": "dispute가 income_notice일 때 다투는 소득금액변동통지의 상대방이 원천징수의무자인 법인인가(소득 귀속자 개인에 대한 통지이면 false): true | false | null",
      "plaintiff_is_corp": "dispute가 income_notice일 때 원고가 그 통지를 받은 원천징수의무자 법인인가(소득 귀속자 등 다른 사람이면 false): true | false | null",
      "net_increase": "dispute가 income_notice일 때 그 통지로 법인의 소득처분 금액이 새로 생기거나 종전(스스로 신고한 소득처분 포함)보다 늘었는가(전체로 줄었으면 false): true | false | null",

      "relation": "kind가 correction일 때 두 처분의 관계. 'increase'(같은 납세의무의 세액을 늘리는 경정: 증액경정. 차액만 추가 고지한 경우 포함) | 'decrease'(세액을 줄이는 경정: 감액경정) | 'separate'(과세단위·과세물건이 달라 납세의무의 단위가 다른 별개의 처분이라고 판결이 인정) | null. 증액경정 뒤에 감액경정이 있었고 쟁점이 증액경정처분·당초 세액을 다툴 수 있는지이면 'increase'.",
      "suit_target": "dispute가 corr_target일 때 납세자가 다투는(또는 법원이 대상 여부를 판단한) 처분. 'original'(당초 신고·결정, 뒤의 증액경정 전에 있던 앞의 처분, 감액경정 뒤 남은 당초분) | 'corrected'(경정처분 그 자체: 증액경정처분 또는 감액경정처분) | null",
      "objection_expired": "dispute가 corr_amount일 때 당초 결정(부과처분, 또는 판결이 '당초처분'으로 다룬 신고납부)에 대한 불복기간(이의신청·심사·심판청구·제소기간)이 증액경정 전에 지났다고 인정되는가: true | false | null(당초가 신고뿐이어서 불복기간이 문제되지 않거나 판결문에 없음)",
      "claim_period_expired": "dispute가 corr_amount일 때 당초 신고 세액에 대한 경정청구기간(국세기본법 제45조의2)이 증액경정 당시 지났다고 인정되는가: true | false(아직 남아 있었다) | null(경정청구 대상이 아니거나 판결문에 없음)",

      "holding": "아래 표의 뜻대로 'lawful' | 'unlawful'. 심리미진 등으로 대법원이 방향을 정하지 않았으면 'undetermined', 표에 맞지 않으면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'accrual_time' | 'fixing_time' | 'not_accrued' | 'not_fixed' | 'collection_not_assessment' | 'notice_is_disposition' | 'no_standing' | 'absorbed' | 'original_closed' | 'original_open' | 'separate_dispositions' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

## dispute 값, 기준일(`ref_date`), `holding`의 뜻

`holding`은 처분 전체의 결론이 아니라 **그 쟁점의 결론**이다. `unlawful`은 납세자 쪽 결론, `lawful`은 과세관청 쪽 결론이다.

| dispute | 쟁점 | ref_date | lawful | unlawful |
|---|---|---|---|---|
| `law_applies` | 과세기간 중(또는 사건 뒤) 개정된 법령을 그 납세의무에 적용할 수 있는가 | 그 개정 법령의 시행일 | 적용할 수 있다(소급과세 아님) | 적용할 수 없다 |
| `insolvency` | 회사정리·회생절차에서 신고되지 않은 조세채권을 부과·징수할 수 있는가(성립시기로 정리채권·회생채권인지가 갈림) | 정리·회생절차 개시결정일 | 부과·징수할 수 있다 | 정리(회생)채권으로 실권되어 할 수 없다 |
| `needs_accrual` | 부과·징수처분이 전제한 납세의무가 (그때) 성립해 있었는가. 지급·통지 등 성립 요건이 갖추어졌는지 포함 | 성립이 그 이전이어야 한다고 다투어진 날(대개 처분일). 그런 다툼이 없으면 null | 성립했다, 처분 유지 | 성립하지 않았다, 처분 위법 |
| `needs_fixing` | 징수처분·압류 등 체납처분이 전제한 납세의무가 (그때) 확정되어 있었는가 | 확정이 그 이전이어야 한다고 다투어진 날(징수처분일·압류일). 없으면 null | 확정되었다, 처분 유지 | 확정되지 않았다, 처분 위법 |
| `transferee` | 사업양수인의 제2차 납세의무: 그 세액이 사업 양도일 이전에 확정되었는가 | 사업 양도일 | 양도일 이전 확정, 제2차 납세의무 있음 | 양도일 뒤 확정, 없음 |
| `notice_nature` | 납세고지를 과세처분(부과처분)으로 보아 취소를 구할 수 있는가, 아니면 이미 확정된 세액의 징수처분일 뿐인가 | null | 징수처분일 뿐이어서 과세처분으로 다툴 수 없다 | 과세처분이므로 다툴 수 있다 |
| `contest_in_collection` | 징수처분(납세고지) 취소소송에서 징수처분 고유의 하자가 아닌 납세의무의 존부·범위를 다툴 수 있는가 | null | 다툴 수 없다 | 다툴 수 있다 |
| `income_notice` | 소득금액변동통지의 취소를 구할 수 있는가(처분성, 법률상 이익, 소의 이익) | null | 구할 수 없다(소 부적법) | 구할 수 있다(처분이고 이익이 있다) |
| `corr_target` | 당초처분과 경정처분 가운데 `suit_target`이 항고소송의 대상으로 존재하는가(독립하여 다툴 수 있는가) | null | 흡수·소멸했거나 독립한 대상이 아니다 | 대상이 된다(독립하여 존속한다) |
| `corr_grounds` | 증액경정처분 취소소송에서 당초 신고·결정분에 관한 위법사유를 주장할 수 있는가 | null | 주장할 수 없다 | 주장할 수 있다 |
| `corr_amount` | 증액경정처분 취소소송에서 증액된 세액을 넘어 당초 신고·결정 세액 부분까지 취소를 구할 수 있는가 | null | 구할 수 없다(증액분 한도) | 구할 수 있다 |

주의:
- 사실 필드에는 판결이 인정한 날짜·사실만 적는다. "성립하였다", "확정되었다" 같은 법원의 결론을 날짜 필드에 맞춰 넣지 않는다. 예: 원천징수 사안에서 `payment_date`는 실제 지급일이고, 과세관청이 징수고지한 날이 아니다.
- `returned`·`return_date`와 `assessment_date`는 **다투는 그 세액**이 어떻게 정해졌는지에 따라 하나만 적는다. 신고한 세액을 납부하지 않아 고지된 것이면 신고 쪽, 정부가 결정·경정한 세액이면 `assessment_date`.
- `notice_valid`는 통지 자체의 존재(송달, 취소·철회 여부)다. 통지 내용이 옳은지는 여기에 적지 않는다.
- `relation: "separate"`는 판결이 두 처분을 납세의무 단위가 다른 별개의 처분이라고 인정한 경우에만 쓴다.
- `corr_target`에서 감액경정이 있은 뒤 감액경정처분 자체의 취소를 구하면 `relation: "decrease", suit_target: "corrected"`, 남은 세액을 다투면 `suit_target: "original"`.
- 한 판결에서 세목·과세기간·처분에 따라 결론이 다르면 쟁점을 나눈다(예: 본세와 가산세, 사업연도별).
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
