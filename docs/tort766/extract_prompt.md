# 판례 구조화 추출 지침 (불법행위 손해배상청구권 소멸시효: 민법 제766조, 국가재정법·구 예산회계법·지방재정법의 5년 시효)

목적: 대법원 판결을 읽고 '불법행위 손해배상청구권이 소멸시효 완성으로 소멸하였는가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
소멸시효와 무관한 쟁점(불법행위 성립, 손해액, 과실상계, 위자료 산정, 절차)은 kind 'other'.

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
      "kind": "'limitation'(불법행위 손해배상청구권의 소멸시효 완성 여부) | 'other'",
      "act_date": "불법행위일, 또는 법원이 장기시효(10년·국가 5년)의 기산점으로 인정한 날(손해의 결과 발생이 현실화된 날 등) YYYY-MM-DD 또는 null",
      "know_date": "피해자나 법정대리인이 손해 및 가해자를 현실적·구체적으로 '안 날'로 법원이 인정한 날(단기 3년 기산점) YYYY-MM-DD 또는 null. 법원이 '아직 알았다고 볼 수 없다'고 했으면 null로 두고 know_unknown을 true로.",
      "know_unknown": "법원이 피해자가 손해·가해자를 알지 못했다(단기시효 미진행)고 판단했으면 true, 아니면 false 또는 null",
      "claim_date": "시효중단 효력이 생긴 가장 이른 날(소 제기·지급명령·가압류·승인 등 법원이 인정한 중단사유) 또는 그런 판단이 없으면 소 제기일 YYYY-MM-DD 또는 null",
      "state_money": "피고가 국가·지방자치단체이고 금전 손해배상청구여서 국가재정법(구 예산회계법)·지방재정법의 5년 시효가 장기시효로 적용되는가: true | false | null",
      "past_history": "진실·화해를 위한 과거사정리 기본법 제2조 제1항 제3호(민간인 집단희생)·제4호(중대한 인권침해·조작의혹) 사건인가: true | false | null",
      "minor_sexual": "미성년자일 때 성폭력·성추행 등 성적 침해를 당한 사건인가: true | false | null",
      "majority_date": "minor_sexual이면 피해자가 성년이 된 날 YYYY-MM-DD 또는 null",
      "abuse": "채무자(피고)의 소멸시효 완성 주장이 신의성실 원칙에 반하는 권리남용으로 배척되었는가(또는 배척되지 않았는가): true | false | null",
      "holding": "대법원 판단이 '시효 완성(청구권 소멸)'이면 'lawful', '시효 미완성 또는 시효 항변 배척'이면 'unlawful', 기산점·중단 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'short_expired' | 'long_expired' | 'not_known' | 'interrupted' | 'abuse' | 'not_expired' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지, 기산점·중단일을 어떻게 보았는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 원고·청구의 결론이 다르면 쟁점을 나눈다.
- 날짜는 판결문에 적힌 대로. 연·월만 있으면 그 달 1일, 연도만 있으면 그 해 1월 1일로 쓰고 note에 '추정'이라 적는다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
