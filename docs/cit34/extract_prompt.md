# 판례 구조화 추출 지침 (대손금·대손충당금: 법인세법 제19조의2·제34조, 구 법인세법 제14조, 구 법인세법 시행령 제21조·제62조)

목적: 대법원 판결을 읽고 '대손금의 손금산입(대손 사유, 귀속 사업연도, 채권 포기와의 구분, 채무보증 구상채권·특수관계인 업무무관 가지급금 제외)과 대손충당금에 관한 처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 2000년 전 구법 사건도 같은 지침으로 추출한다.
대손금·대손충당금과 무관한 쟁점(접대비, 부당행위계산 부인과 인정이자 그 자체, 업무무관 가지급금의 지급이자 손금불산입, 소득처분의 귀속자, 부가가치세 대손세액공제, 면제소득 안분, 절차 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 법인세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'baddebt'(대손금·대손충당금 판단이 그 쟁점의 결론을 좌우) | 'other'",
      "event_date": "다투는 사업연도의 종료일 YYYY-MM-DD(예: '1996 사업연도'이고 결산일이 따로 없으면 1996-12-31, 3월 말 결산이면 그 날짜). 여러 사업연도면 가장 이른 사업연도의 종료일. 알 수 없으면 null",
      "disposition": "과세관청이 한 처분(또는 납세자 주장을 배척한 내용)의 종류: 'deny_loss'(납세자가 대손금으로 손금에 넣었거나 넣어야 한다고 주장하는 금액의 손금산입을 부인) | 'include_income'(채권·이자·사용료·인정이자 등을 익금에 산입하였고, 납세자는 그 채권이 회수불능이라는 이유로 다툼) | 'deny_reserve'(대손충당금 계상액의 손금산입을 전부 또는 한도초과분만큼 부인) | 'waiver'(법인이 채권을 포기·면제한 것으로 보아 익금산입·소득처분 등을 함) | null",
      "claim_exists": "그 채권이 실제로 존재하는가(장부에만 있는 가공채권이면 false): true | false | null",
      "loss_ground": "납세자가 내세우는(또는 법원이 본) 대손 사유의 유형: 'extinct'(청구권이 법적으로 소멸하거나 법정 절차로 회수불능이 확정: 소멸시효 완성, 회사정리·회생계획인가 결정이나 면책결정에 따라 회수불능으로 확정, 경매가 취소된 압류채권, 수출채권 회수의무 면제) | 'insolvency'(채무자의 파산·강제집행·형의 집행·사업의 폐지·사망·실종·행방불명·부도·무자력·국세결손처분 등으로 회수할 수 없다는 것) | 'dishonor'(부도발생일부터 6월 이상 지난 수표·어음상의 채권 또는 중소기업 외상매출금) | 'small'(회수기일이 6월 이상 지난 소액 채권) | null",
      "uncollectible_in_year": "event_date의 사업연도 종료일까지 그 채권의 회수불능(loss_ground가 extinct이면 그 사유의 발생)이 객관적으로 확정되었다고 법원이 인정했는가: true | false | null. '회수불능이라 볼 수 없다', '구상권 행사가 가능하다', '대손요건을 충족하지 못했다'면 false. 원심이 인정한 것을 대법원이 배척하지 않았으면 그 인정을 따른다",
      "booked_in_year": "법인이 event_date의 사업연도 결산에서 그 채권을 대손금으로 손비 계상(대손처리)했는가: true | false | null. 대손충당금 설정은 대손처리가 아니다. 나중에 경정청구·소송에서 주장만 한 것이면 false",
      "dishonor_date": "loss_ground가 dishonor일 때 부도발생일(어음·수표의 지급기일, 그 전에 부도확인을 받았으면 부도확인일) YYYY-MM-DD 또는 null",
      "six_months_passed": "dishonor_date를 알 수 없을 때, 사업연도 종료일에 부도발생일부터 6월 이상 지났다고 판결이 인정했는가: true | false | null",
      "mortgage_on_debtor": "법인이 채무자의 재산에 저당권을 설정하고 있는가(판결이 인정한 사실): true | false | null",
      "claim_amount": "loss_ground가 small일 때 채무자별 채권가액(원, 정수) 또는 null",
      "due_date": "loss_ground가 small일 때 회수기일 YYYY-MM-DD 또는 null",
      "guarantee_claim": "그 채권이 채무보증(연대보증 등)을 이행(대위변제)하여 생긴 구상채권인가: true | false | null",
      "guarantee_exempt": "guarantee_claim이 true일 때, 그 채무보증이 법령이 대손을 허용하는 예외 채무보증(공정거래법상 허용 보증, 금융회사·신용보증사업 법인의 보증, 위탁기업의 수탁기업 보증, 건설업 관련 보증 등)이라고 판결이 판단했는가: true | false | null(판결이 이 점을 말하지 않으면 null)",
      "guarantee_date": "guarantee_claim이 true일 때 그 채무보증을 한 날(기한을 연장했으면 연장일) YYYY-MM-DD 또는 null",
      "related_at_loan": "법인이 그 돈을 대여·지급할 당시 채무자가 법인의 특수관계인(특수관계자)이었는가: true | false | null",
      "related_at_loss": "대손사유가 발생한 때(대손충당금 쟁점이면 그 충당금을 계상한 사업연도)에 채무자가 특수관계인이었는가: true | false | null. 특수관계가 중간에 소멸했는지 판결이 확정하지 않았으면 null",
      "advance_unrelated": "그 채권이 '업무와 관련 없이 지급한 가지급금 등'(업무무관 대여금, 대여금에 준하는 채권, 정당한 사유 없이 회수를 지연한 채권)이라고 법원이 판단했는가: true | false | null. 법원이 '업무무관 가지급금으로 볼 수 없다', '정당한 사유 없이 회수를 지연했다고 보기 어렵다'고 하면 false, '단정할 수 없다'며 심리를 더 하라고 하면 null. 특수관계 여부와 따로 적는다",
      "loan_date": "그 대여일 YYYY-MM-DD 또는 null",
      "claim_type": "대손충당금 쟁점에서 그 채권의 종류: 'trade'(외상매출금) | 'loan'(대여금) | 'note_or_due'(어음상의 채권·미수금·공사미수금) | 'tort_damages'(횡령 등 불법행위로 인한 손해배상채권) | 'other' | null",
      "gaap_target": "claim_type이 tort_damages·other일 때 그 채권이 기업회계기준(및 관행)상 대손충당금 설정대상 채권이라고 판결이 인정했는가: true | false | null",
      "financial_institution": "그 법인이 은행·보험회사 등 대손충당금 한도 규정에 열거된 금융회사 등인가: true | false | null",
      "reserve": {"balance": "설정대상 채권잔액(원) 또는 null", "loss_amount": "당해 사업연도 대손금(원) 또는 null", "prev_balance": "직전 사업연도 종료일 채권잔액(원) 또는 null", "regulator_required": "금융감독기관 기준에 따라 적립하여야 하는 금액(원) 또는 null", "booked": "법인이 계상한 대손충당금(원) 또는 null", "allowed_by_office": "과세관청이 인정한 한도액(원) 또는 null"},
      "office_limit_narrowed": "대손충당금 한도초과 쟁점에서, 과세관청이 법령이 정한 한도 계산방법 가운데 하나만 쓰도록 하거나 설정대상 채권의 일부를 채권잔액에서 빼고 한도를 계산했다고 법원이 보았는가: true | false | null(한도가 쟁점이 아니면 null)",
      "waiver_expressed": "disposition이 waiver일 때, 법인이 채무자에게 채권 포기(채무면제)의 의사를 표시했다고 법원이 인정했는가: true | false | null('단정할 수 없다'면 null)",
      "reserve_only": "disposition이 waiver일 때, 과세관청이나 원심이 포기의 근거로 든 것이 그 채권에 대한 대손충당금 설정(평가계정 계상)뿐인가: true | false | null",
      "holding": "그 쟁점에 관한 과세처분이 적법하다는 대법원 판단이면 'lawful', 위법이면 'unlawful', 사실을 더 심리해야 결론이 나는 것으로 남겼으면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원이 밝힌 법리 방향으로 쓰고 note에 적는다",
      "holding_reason": "'no_claim' | 'not_uncollectible' | 'not_booked' | 'bad_debt_allowed' | 'guarantee_claim' | 'unrelated_advance' | 'reserve_target' | 'reserve_limit' | 'no_waiver' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 처분의 내용(`disposition`, `office_limit_narrowed`, `reserve.allowed_by_office`)과 거래·회계 사실(나머지)을 구분한다. '손금에 산입할 수 있다/없다'는 결론은 어느 사실 필드에도 적지 않는다. `holding`에만 적는다.
- 한 판결에서 채권(채무자)마다 결론이 다르면 쟁점을 나눈다. 같은 채권 안에서도 법원이 부분을 갈라 달리 판단하면(예: 변제자력 범위 안과 밖) 나눈다.
- `uncollectible_in_year`는 "그 사업연도에" 회수불능이 확정되었는지다. 나중 사업연도에 확정되었다고 하면 false.
- 보증채무를 이행한 날 이미 주채무자가 무자력이어서 구상권을 행사할 수 없었다고 인정되면 `loss_ground`는 'insolvency', `uncollectible_in_year`는 true다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 판결이 말하지 않은 것은 추측하지 말고 null.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null, `reserve`는 객체 그대로 두고 값만 null).
