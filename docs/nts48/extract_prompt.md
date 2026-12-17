# 판례 구조화 추출 지침 (가산세 감면 '정당한 사유': 국세기본법 제48조 제1항, 그 전 판례 법리·개별 세법 가산세 조항)

목적: 대법원 판결을 읽고 '납세자가 의무를 이행하지 않은 데 정당한 사유가 있어 가산세를 부과할 수 없는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
가산세 세율·계산, 본세 과세 여부, 가산세 부과처분의 형식(종류·세액 산출근거 미기재)만 다룬 쟁점은 kind 'other'로 넣는다.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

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
      "kind": "'justifiable'(가산세 정당한 사유 해당 여부) | 'other'",
      "event_date": "문제된 신고·납부 등 의무의 기한 또는 과세기간 말 YYYY-MM-DD 또는 null",
      "penalty_type": "'underreport'(과소·무신고) | 'late_payment'(납부불성실·납부지연) | 'withholding'(원천징수 불이행) | 'invoice'(세금계산서·계산서·지급명세서 등 협력의무) | 'other' | null",
      "law_ignorance": "납세자 쪽 사정이 법령의 부지·착오·오해에 그치는가(그렇다고 판단되면 true): true | false | null",
      "interpretive_dispute": "세법 해석상 견해가 갈려 납세자가 의무를 알지 못한 것이 무리가 아니라고 볼 만한가(법원 판단 기준): true | false | null",
      "authority_reliance": "과세관청의 공적 견해 표명(질의회신, 예규, 과세 관행, 세무공무원의 안내)을 믿고 따른 것인가: true | false | null",
      "impossibility": "의무 이행을 기대할 수 없는 객관적 사정(사실관계가 납세자 책임 없이 확정되지 않음, 소송 결과에 따라 비로소 확정, 법령상 장애 등)이 있는가: true | false | null",
      "third_party_fault": "세무대리인·거래상대방·직원 등 제3자의 잘못이 원인이라고 주장된 사안인가: true | false | null",
      "holding": "대법원 판단이 '정당한 사유 있음 → 가산세 부과 불가'면 'no_penalty', '정당한 사유 없음 → 가산세 적법'이면 'penalty', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'ignorance'(법령 부지·오해에 불과) | 'dispute'(해석상 견해 대립) | 'reliance'(과세관청 견해 신뢰) | 'impossibility' | 'third_party' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 가산세·여러 기간이 있고 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
