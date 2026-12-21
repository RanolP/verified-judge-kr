# 판례 구조화 추출 지침 (조세소송의 대상: 행정소송법 제2조·제19조)

목적: 대법원 판결을 읽고 '조세소송에서 원고가 다투는 그 행위가 항고소송(취소소송·무효확인소송)의 대상이 되어 소가 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

kind 'target'의 범위: 판결이 **소의 대상**에 관하여 명시적으로 판단한 쟁점.
- 어떤 행위(소득금액변동통지, 세무조사결정, 결손처분·그 취소, 공매통지, 국세환급금 결정, 그 밖의 통지·결정)가 항고소송의 대상인 처분인가
- 신청에 대한 거부(경정청구 거부, 환급 거부, 압류해제 거부 등)가 거부처분인가
- 원고가 다투는 처분이 실제로 존재하는가
- 당초 처분(또는 신고)과 그 뒤의 증액경정·감액경정 가운데 무엇이 소의 대상인가, 감액경정으로 없어진 부분을 다툴 수 있는가

다음은 kind 'other': 처분사유의 교환·변경과 심판 범위(정당한 세액), 당연무효 여부, 선행처분 하자의 승계(후행 처분 취소소송에서 선행 처분의 위법을 주장할 수 있는가),
전심절차·제소기간(감액·증액경정 뒤 어느 처분을 기준으로 기간을 세는가 포함), 경정청구의 기간·사유 요건, 원고적격·피고적격, 본안(세액·과세요건), 납세고지 방식.
소의 대상에 관하여 다툼도 직권 판단도 없이 본안만 판단한 판결은 'target' 쟁점을 만들지 않는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 행정소송법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'target' | 'other'",
      "event_date": "원고가 소로 다투는 그 행위(처분·통지·거부 회신)가 있은 날 YYYY-MM-DD 또는 null",
      "sued_act": "원고가 소로 취소·무효확인을 구하는 행위의 종류. 'assessment'(세액을 정하여 고지한 부과처분·징수처분·예정결정, 또는 신고로 확정된 세액. 뒤에 경정이 있었는지는 아래 필드에 적는다) | 'increase'(앞선 신고·처분의 세액을 늘린 증액경정처분·재처분 자체) | 'decrease'(세액을 줄인 감액경정결정 자체) | 'refusal'(납세자의 신청·청구를 받아들이지 않은 거부·거부 회신. 경정청구 거부, 압류해제 거부 등) | 'refund_decision'(이미 납부한 세액의 환급을 구하는 신청에 대한 국세환급금 결정·환급거부결정. 세액 자체의 감액을 구하는 경정청구의 거부는 'refusal') | 'income_notice'(소득처분에 따른 소득금액변동통지) | 'audit_decision'(세무조사결정·세무조사 통지) | 'writeoff'(결손처분) | 'writeoff_cancel'(결손처분의 취소) | 'auction_notice'(공매통지) | 'other_act'(그 밖의 통지·결정·내부행위) | null",
      "act_exists": "원고가 다투는 그 행위(또는 그 부분)가 실제로 있었는가. 판결이 '그런 처분(거부처분)은 존재하지 않는다'고 하면 false, 존재를 인정하면 true: true | false | null(존부가 쟁점이 아님)",
      "by_authority": "그 행위를 한 주체가 행정청(과세관청, 권한을 위임·위탁받은 기관 포함)인가: true | false | null(쟁점이 아님)",
      "later_increase": "sued_act가 'assessment'일 때, 그 뒤에 과세관청이 세액을 늘려 다시 결정·고지한 처분(증액경정, 같은 과세기간 전체에 대한 재결정, 추가 징수처분 등)이 있었는가: true | false | null",
      "later_separate_unit": "later_increase가 true일 때, 뒤의 처분이 앞의 처분과 납세의무의 단위(세목·과세기간·과세대상)가 달라 별개의 처분이라고 판결이 보았는가(별개면 true, 같은 납세의무의 세액을 다시 정한 것이면 false): true | false | null",
      "later_decrease": "sued_act가 'assessment'일 때, 그 뒤에 감액경정이나 일부·전부 직권취소가 있었는가: true | false | null",
      "sued_part_cancelled": "later_decrease가 true일 때, 이 쟁점에서 취소를 구하는 부분이 감액경정·직권취소로 이미 없어진 부분인가(없어진 부분이면 true, 취소되지 않고 남은 부분이면 false): true | false | null",
      "application_basis": "sued_act가 'refusal'일 때, 그 신청을 할 권리의 근거. 'statute'(법령이 그 신청·청구를 규정하거나 행정청에 그에 따른 조치 의무를 지움: 국세기본법 제45조의2 경정청구, 국세징수법상 압류해제 등) | 'recognized'(명문 규정은 없지만 판결이 조리상·해석상 신청권을 인정) | 'none'(판결이 법령상 근거도 조리상 신청권도 없다고 봄) | null(판결이 말하지 않음)",
      "notice_recipient": "sued_act가 'income_notice'일 때 통지를 받은 자: 'withholder'(원천징수의무자인 법인 등) | 'earner'(소득의 귀속자, 원천납세의무자) | null",
      "writeoff_date": "sued_act가 'writeoff' 또는 'writeoff_cancel'일 때 그 결손처분(취소의 대상인 결손처분)이 있은 날 YYYY-MM-DD 또는 null. 여러 개면 가장 이른 날, 결론이 갈리면 쟁점을 나눈다",
      "duty_arises": "그 행위가 있음으로써 법령상 상대방에게 납세의무가 성립·확정·부활하거나 납부·신고·수인 등 새 의무가 생긴다고 판결이 보았는가: true | false | null(판결이 말하지 않음)",
      "internal_step": "그 행위가 이미 확정된 권리·의무에 관한 행정청 내부의 사무처리이거나 다른 처분을 위한 절차(절차적 요건, 절차의 종료·재개)에 그친다고 판결이 보았는가: true | false | null(판결이 말하지 않음)",
      "holding": "대법원 판단이 '그 행위(그 부분)는 항고소송의 대상이 되어 소가 대상의 면에서 적법하다'이면 'lawful', '대상이 될 수 없어(처분이 아님, 처분 부존재, 증액경정에 흡수, 감액경정 자체, 이미 취소된 부분) 소가 부적법하다'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'direct_effect' | 'internal_step' | 'no_act' | 'no_right_to_apply' | 'new_refusal' | 'absorbed' | 'increase' | 'separate_unit' | 'decrease' | 'cancelled_part' | 'remaining_part' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "소의 대상에 관한 핵심 문장 1~2개를 판결문 그대로 인용(최대 400자) 또는 null"
}
```

주의:
- `sued_act`는 **원고가 청구취지에서 취소·무효확인을 구한 행위**다. 판결이 "대상은 A가 아니라 B"라고 했다면 `sued_act`에는 원고가 실제로 다툰 A를 적는다.
  예: 원고가 감액경정결정을 다투었고 판결이 "대상은 당초 처분 중 남은 부분"이라고 했으면 `sued_act`는 'decrease'. 원고가 당초 처분을 다투었는데 뒤에 증액경정이 있었으면 `sued_act`는 'assessment', `later_increase`는 true.
- 원고가 증액경정처분을 다투면서 당초 신고·결정분의 위법까지 주장한 경우 `sued_act`는 'increase'(그 처분 자체가 대상).
- 한 판결에서 청구 부분별로 결론이 다르면(예: 감액된 부분은 부적법, 남은 부분은 대상) 쟁점을 나눈다.
- `duty_arises`, `internal_step`은 판결 이유에 그렇게 적힌 때만 채운다. 결론(처분이다/아니다)만 있고 이유가 없으면 null. 반대의견·원심 판단이 아니라 대법원(다수의견)의 판단을 적는다.
- `application_basis`는 신청권의 근거만 본다. 경정청구 기간 도과 등 신청 요건의 충족 여부는 이 영역이 아니다(kind 'other').
- `act_exists`는 처분의 **존부**다. 처분은 있었으나 증액경정에 흡수되었다는 것은 `later_increase`로 적고 `act_exists`를 false로 적지 않는다.
- holding은 소의 대상 쟁점의 결론만 적는다. 같은 청구가 제소기간·전심절차 때문에 부적법하게 된 것은 이 쟁점의 holding이 아니다(그것만 판단했으면 kind 'other').
- 대법원이 대상적격을 따로 설시한 뒤 본안 판단으로 나아갔으면 'lawful'.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
