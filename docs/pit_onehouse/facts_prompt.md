# 1세대1주택 판례 사실 추출 지침 (규칙 고정 후, 기계 변환용)

규칙(`VerifiedJudgeKr/PIT/OneHouse/Statute.lean`)을 고정한 뒤 검증용·hold-out 판결에 쓰는 지침이다.
출력 JSON은 `scripts/pit_onehouse/convert.py`가 그대로 TSV로 옮긴다. 추출자는 판결문만 읽는다.
Lean 코드, TSV, 이 디렉터리의 다른 추출 파일은 열지 않는다. 규칙이 어떤 결론을 낼지 맞추려 하지 않는다.

## 원칙

1. 판결문에 적힌 사실과 그 법원의 판단만 적는다. 없으면 `null` 또는 아래의 기본값이다. 추측하지 않는다.
2. 판결 하나에 1세대1주택 비과세 요건 쟁점이 여럿이면 `issues`를 나눈다.
   비과세 요건이 아닌 쟁점(세액·양도차익 계산, 장기보유특별공제, 감면, 절차, 가산세, 신의칙, 다른 세목)은
   `about_exemption: false`와 `summary`만 적는다.
3. 사실 필드는 그 법원이 인정한 사실(대법원은 원심 인정 사실 중 대법원이 전제한 것)이다.
   "법원 판단" 필드는 그 법원 자신의 판단이다. 대법원이 원심 판단을 뒤집었으면 대법원의 판단을 적는다.
4. 날짜는 `YYYY-MM-DD`. 달까지만 나오면 `YYYY-MM`, 해만 나오면 `YYYY`.
5. 기간(개월)은 판결문에 두 날짜가 있거나 기간이 적혀 있을 때만 만(滿) 개월 수로 적는다. "3년 이상"처럼만 나오면 그 최솟값(36).

## 쟁점 하나의 필드

| 필드 | 뜻 | 기본값 |
|---|---|---|
| `citation.law_before_no` | 판결이 적용한 "구 소득세법(… 법률 제N호로 (전문)개정되기 전의 것)"의 N. 표기가 없으면 null | null |
| `citation.decree_before_no` | "구 소득세법 시행령(… 대통령령 제N호로 개정되기 전의 것)"의 N | null |
| `transfer` | 법원이 양도시기로 본 날(대금청산일 등). 쟁점이 양도시기이면 법원이 택한 날 | null |
| `household` | 납세자가 주장하는 세대 구성이 인정되는가(법원 판단). 세대 구성이 부정되어 비과세가 안 되면 false | true |
| `subject_is_house` | 양도 자산 중 쟁점 부분이 주택(또는 그 부수토지)인가(법원 판단). 겸용주택에서 주택 외 부분으로 본 쟁점 부분, 주택이 아닌 건물, 부수토지 한도 초과 부분, 나대지는 false | true |
| `entitlement` | 양도 자산이 재개발·재건축 조합원의 입주자 지위(분양권·조합원입주권)이면 `{"base_met": …}`, 아니면 null. `base_met`: 관리처분계획 인가일·사업계획 승인일(그 전 철거일) 현재 기존주택이 보유·거주기간 요건을 갖추었다는 법원 판단(true/false, 판단 없으면 null) | null |
| `subject_acquired` | 법원이 양도 자산의 취득시기로 본 날 | null |
| `others` | 양도일 무렵 납세자 세대(법원이 같은 세대로 본 사람 포함)가 가진 다른 주택·조합원입주권·분양권 목록. 법원이 별도 세대 소유라고 본 것은 넣지 않는다 | [] |
| `others[].kind` | `house` / `entitlement`(조합원입주권·재건축 입주자 지위) / `presale`(분양권) | house |
| `others[].dwelling_structure` | 주거용 구조·기능을 갖춘 건물인가(법원 판단. 공부상 용도·사업용 등재·일시적 미사용과 무관하게) | true |
| `others[].used_as_dwelling` | 양도일 현재 실제로 주거에 쓰고 있었는가 | true |
| `others[].approval` | 입주권이면 관리처분계획 인가일(구 재건축은 사업계획 승인일) | null |
| `others[].acquired` | 그 자산의 취득일(법원이 본 취득시기) | null |
| `others[].held` | 양도일 현재 세대가 보유하는가. 양도일 전에 처분했으면 false, 법원이 정하지 않았으면 null | true |
| `holding_months` | 양도 자산의 보유기간(개월). 보유기간이 다투어지지 않고 날짜도 없으면 null | null |
| `residence_months` | 납세자 세대의 거주기간(개월). 별도 세대 가족의 거주는 넣지 않는다. 거주가 쟁점이 아니고 기간도 없으면 null | null |
| `residence_area` | 판결이 이 주택에 거주기간 요건이 적용된다고 보았는가. 1995년 이전 구법 사건(모든 주택에 거주요건)은 true, 2002~2011년 서울·과천·5대 신도시 주택은 true, 2017년 이후 취득 당시 조정대상지역 주택은 true, 그 밖에는 false | false |
| `period_exception` | 보유·거주기간 제한을 받지 않는 사유(수용·협의매수, 해외이주, 취학·근무·질병 등 부득이한 사유, 건설임대주택 5년 거주, 재개발·재건축 이주 등)에 해당한다는 법원 판단 | false |
| `high_value` | 양도 당시 고급주택·고가주택이라는 법원 판단 | false |
| `land_after_expropriation_months` | 주택이 수용·협의매수된 뒤 잔존 주택·부수토지를 양도하기까지 걸린 개월 수 | null |
| `special` | 아래 | `{"type": "none"}` |
| `expect` | 그 법원의 결론: `exempt`(비과세), `taxable`(과세), `excess_only`(1세대1주택 요건은 갖추었고 고가주택이라 기준금액 초과분만 과세), `undetermined`(파기환송 등으로 비과세 여부의 방향이 정해지지 않음). 파기환송이라도 판시 법리와 인정 사실로 방향이 정해지면 그 방향 | — |
| `note` | 쟁점과 결론 한두 문장. 필드로 옮기며 내린 판단(어림한 날짜 등)도 적는다 | — |
| `quote` | 결론을 뒷받침하는 판결문 인용(150자 이내) | — |

## `special`

납세자가 주장했거나 법원이 검토한 특례. 여러 개면 법원 결론을 좌우한 것 하나.

- `{"type": "none"}`: 특례 주장 없음.
- `{"type": "temporary_two", "new_acquired": 날짜, "rebuild_of_own": bool, "one_house_before": bool, "both_adjusted": bool, "new_contract": 날짜|null, "moved_in": bool|null}`:
  일시적 2주택(대체취득). `new_acquired`: 다른(신규) 주택의 취득일(법원이 본 취득시기). `rebuild_of_own`: 그 신규 주택이 세대가 이미 가진 주택·대지를 재건축·신축한 것인가(기본 false).
  `one_house_before`: 신규 주택 취득 당시 1주택 세대였는가(기본 true). `both_adjusted`: 종전·신규 주택이 모두 조정대상지역이어서 단축된 기간이 문제되는가(기본 false).
  `new_contract`: 신규 주택 매매계약·계약금 지급일. `moved_in`: 신규 주택 전입 요건을 갖추었다는 법원 판단(요건이 문제되지 않으면 null).
  이 특례에서는 신규 주택을 `others`에도 넣는다.
- `{"type": "marriage", "date": 혼인일, "each_had_one": bool}`: 혼인 합가. 혼인 당시 각자 1주택이었는가.
- `{"type": "parent_support", "date": 합가일, "each_had_one": bool}`: 동거봉양 합가.
- `{"type": "rural", "prior_sale": bool, "prior_sale_eligible": bool}`: 귀농주택. 귀농 후 앞서 양도한 일반주택이 있는가, 있다면 그 양도가 비과세 요건을 갖춘 양도였는가.
- `{"type": "other", "name": "상속주택|공동상속주택|농어촌주택|장기임대주택|…", "applies": bool}`: 그 밖의 특례와 그 적용 여부(법원 판단).
  공동상속주택 소유자 판정처럼 다른 주택을 세대의 주택으로 보지 않는 법리는 이 유형으로 적는다.

## 출력

판결 하나당 객체, 전체는 JSON 배열.

```json
[{"file": "대법원/대법원_1997-12-26_97누16404.md", "case": "97누16404", "date": "1997-12-26",
  "issues": [{"id": "1", "about_exemption": true, "summary": "…",
    "citation": {"law_before_no": 4803, "decree_before_no": 14467},
    "transfer": "1992-10-22", "household": true, "subject_is_house": true, "entitlement": null,
    "subject_acquired": "1987-12-17",
    "others": [{"kind": "house", "dwelling_structure": true, "used_as_dwelling": true, "approval": null, "acquired": "1991-06-29", "held": true}],
    "holding_months": null, "residence_months": null, "residence_area": true, "period_exception": false,
    "high_value": false, "land_after_expropriation_months": null,
    "special": {"type": "temporary_two", "new_acquired": "1991-06-29", "rebuild_of_own": false, "one_house_before": true, "both_adjusted": false, "new_contract": null, "moved_in": null},
    "expect": "taxable", "note": "…", "quote": "…"}]}]
```
