# 1세대1주택 비과세 판례 추출 지침 (2차, 독립 재추출)

대상: 소득세법 제89조(구법 제5조 제6호 (자)목)·시행령 제154조~제156조(구 시행령 제15조)의 1세대1주택
양도소득세 비과세가 쟁점인 판결. 판결문(`## 판시사항`, `## 판결요지`, `## 참조조문`, `## 판례내용`)만 읽는다.
이 저장소의 다른 추출 파일(`docs/pit_onehouse/*_extract.json`), TSV(`scripts/pit_onehouse/`), Lean 코드는 열지 않는다.

원칙:

1. 판결문에 적힌 사실만 적는다. 적혀 있지 않으면 `null`이다. 추측해서 채우지 않는다.
2. 법원이 인정한 사실과 법원의 판단을 구분한다. 사실 필드는 법원이 인정한 사실(대법원은 원심이 인정하고 대법원이 받아들인 사실)이다.
3. 날짜는 `YYYY-MM-DD`. 월까지만 나오면 `YYYY-MM`, 연도만이면 `YYYY`.
4. 판결 하나에 비과세 요건 쟁점이 여럿이면 `issues`를 나눈다. 비과세 요건과 무관한 쟁점(세액 계산, 절차, 가산세 등)은
   `about_exemption: false`로 요약만 적는다.
5. 결론은 그 법원 자신의 판단이다. 파기환송이면 대법원이 밝힌 방향(`exempt`/`taxable`)을 적고, 방향이 정해지지 않으면 `remand_open`.

판결 하나당 JSON 객체:

```json
{
 "file": "대법원/대법원_2005-03-11_2004두9456.md",
 "case": "2004두9456", "date": "2005-03-11", "court": "대법원",
 "outcome": "상고기각|파기환송|파기자판|청구인용|청구기각|…",
 "citation": {
   "law_explicit": "참조조문·판결이유의 '구 소득세법(… 법률 제N호로 개정되기 전의 것)' 원문 또는 null",
   "law_before_no": 4803,
   "decree_explicit": "'구 소득세법 시행령(… 대통령령 제N호로 개정되기 전의 것)' 원문 또는 null",
   "decree_before_no": 14467,
   "articles": ["판결이 적용한 조문을 적힌 대로. 예: 구 시행령 제155조 제1항"]
 },
 "issues": [{
   "id": "1",
   "about_exemption": true,
   "summary": "쟁점 한 문장",
   "transfer": {"contract_date": null, "balance_date": null, "registration_date": null,
                "court_transfer_date": "법원이 양도시기로 본 날", "note": null},
   "subject": {
     "kind": "house|land_only|mixed_use|redevelopment_right|presale_right|other",
     "acquired": "법원이 취득시기로 본 날", "acquired_how": "매매|상속|증여|신축|재건축|경매|…",
     "actual_residential_use": true,
     "mixed_use": {"house_area": null, "other_area": null, "court_treats_as_house": null},
     "appurtenant_land_note": null,
     "price": null, "high_value": null, "high_value_note": null
   },
   "household": {"taxpayer_has_spouse": null, "court_single_household": null, "note": "세대 판단에 쓰인 사실과 법원 판단"},
   "other_assets": [{
     "desc": "양도일 현재 세대가 가진 다른 주택·입주권·분양권 하나",
     "kind": "house|redevelopment_right|presale_right|inherited_house|rural_house|rental_house|other",
     "acquired": null, "acquired_how": null, "owner": "본인|배우자|세대원|별도 세대 가족|…",
     "actual_residential_use": null, "registered_use": null,
     "plan_approval_date": "입주권이면 관리처분계획 인가일(재건축 사업시행인가일)",
     "disposed_before_transfer": null,
     "court_counts_as_house": true, "note": null
   }],
   "court_house_count_at_transfer": null,
   "periods": {
     "holding_months": null, "holding_note": "법원이 계산한 보유기간과 기산·종료일",
     "residence_months": null, "residence_note": null,
     "residence_requirement_applies": null, "location": "주택 소재지(시·구)",
     "requirement_stated": "판결이 든 기간 요건(예: 3년 이상 보유 및 2년 이상 거주)",
     "exception_claimed": "수용|해외이주|취학·근무·질병 등 부득이한 사유|건설임대주택|재개발·재건축|null",
     "exception_facts": null, "court_exception_applies": null
   },
   "special": {
     "type": "temporary_two|inheritance|co_inherited|parent_support|marriage|rural|reconstruction|rental|relocation|none",
     "new_house_acquired": null, "new_house_first_held": "그 주택(또는 종전 건물·대지)을 처음 가진 날",
     "event_date": "혼인일·합가일·상속개시일 등",
     "period_stated": "판결이 든 기간(예: 1년 이내)",
     "sub_requirements": [{"req": "요건", "facts": "해당 사실", "court_met": true}],
     "court_applies": null
   },
   "expropriation_remaining_land_months": null,
   "conclusion": "exempt|taxable|partial|remand_open|other",
   "conclusion_note": "법원 결론과 이유 한두 문장. partial이면 어느 부분이 비과세인지",
   "legal_rules": ["법원이 선언한 일반 법리(원문에 가깝게)"]
 }],
 "quote": "결론을 뒷받침하는 판결문 원문 인용(200자 이내)",
 "uncertain": ["추출하며 확신하지 못한 점"]
}
```
