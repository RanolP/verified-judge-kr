# 판례 구조화 추출 지침 (국세기본법 제15조 신의성실, 제18조 제2항 소급과세 금지·제3항 비과세관행)

목적: 대법원 판결을 읽고 (가) 과세관청에 대한 신의성실원칙(공적 견해표명에 반하는 처분), (나) 납세자에 대한 신의성실원칙,
(다) 비과세관행(제18조 제3항), (라) 소급과세 금지(제18조 제2항) 위반 여부 판단만 JSON으로 구조화한다. Lean 4 형식화 모델
(요건 충족 → 처분 위법·주장 배척)의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실·판단만 옮기고, 없으면 null.
제18조 제1항(세법 해석 기준·실질과세)만 다룬 쟁점은 넣지 않는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "doctrine": "'good_faith_authority'(과세관청 신의칙) | 'good_faith_taxpayer'(납세자 신의칙) | 'non_taxation_practice'(비과세관행) | 'retroactivity'(소급과세 금지) | 'other'",
      "public_statement": "(가) 과세관청이 납세자에게 신뢰의 대상이 되는 공적인 견해를 표명했는가: true | false | null",
      "statement_kind": "견해표명의 형태(서면 회신, 질의회신, 세무공무원 구두 안내, 비과세 결정, 사업자등록, 과세누락, 국세청 예규, 다른 납세자에 대한 처분 등) 또는 null",
      "statement_by_competent": "견해표명이 권한 있는 기관·담당자에 의해 이루어졌는가(담당 조직·지위·업무 등 실질 판단 포함): true | false | null",
      "taxpayer_no_fault": "(가) 납세자가 그 견해를 신뢰한 데 귀책사유가 없는가: true | false | null",
      "reliance_act": "(가) 납세자가 그 신뢰에 기초해 어떤 행위를 했는가: true | false | null",
      "contrary_disposition": "(가) 과세관청이 견해표명에 반하는 처분을 했는가: true | false | null",
      "interest_harmed": "(가) 그로 인해 납세자의 이익이 침해되었는가: true | false | null",
      "facts_changed": "견해표명 후 그 전제가 된 사정이나 법령이 바뀌었는가(바뀌면 견해 효력 상실): true | false | null",
      "long_non_taxation": "(다) 상당한 기간 과세하지 않은 객관적 사실이 있는가: true | false | null",
      "intent_not_to_tax": "(다) 과세관청이 과세할 수 있음을 알면서도 특별한 사정 때문에 과세하지 않는다는 의사가 있고 그것이 명시적·묵시적으로 표시되었는가: true | false | null",
      "taxpayer_betrayal": "(나) 납세자에게 배신적 행위가 있고, 과세관청이 그것을 신뢰했으며, 그 신뢰가 보호할 가치가 있는가(납세자 신의칙의 요건 전체): true | false | null",
      "liability_established_before": "(라) 새 법령·해석 시행 전에 납세의무가 이미 성립했는가(과세기간 진행 중이면 false): true | false | null",
      "retroactive_application": "(라) 새 법령·해석을 그 전 성립분에 적용했는가: true | false | null",
      "holding": "원칙 위반을 인정해 처분 위법(납세자 신의칙은 납세자 주장 배척) 방향이면 'violated', 위반 아님이면 'not_violated', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "실패하거나 충족된 핵심 요건: 'no_public_statement' | 'fault' | 'no_reliance' | 'facts_changed' | 'no_practice' | 'no_intent' | 'not_retroactive' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 납세자 신의칙(나)에서 'violated'는 "납세자의 주장이 신의칙에 반해 허용되지 않는다"는 뜻이다.
- 날짜는 판결문에 적힌 것만.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
