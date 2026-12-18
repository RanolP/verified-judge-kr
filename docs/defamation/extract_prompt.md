# 판례 구조화 추출 지침 (형법 명예훼손·모욕: 제307조, 제309조, 제310조, 제311조)

목적: 대법원 형사 판결을 읽고 명예훼손죄·출판물 명예훼손죄·모욕죄의 구성요건과 위법성조각 판단만 JSON으로 구조화한다. Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실과 판단만 옮기고, 없으면 null.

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
      "charge": "'307-1' | '307-2' | '309-1' | '309-2' | '311' | 정보통신망법 제70조면 'net70-1' | 'net70-2'. 공소장변경·축소사실이면 원래 죄명과 법원이 판단한 죄명을 note에",
      "act_date": "행위일 YYYY-MM-DD 또는 null",
      "statement": "적시·표현 내용 요약(최대 120자)",
      "medium": "'oral'(말) | 'print'(신문·잡지·서적·전단 등 인쇄물) | 'broadcast' | 'internet' | 'letter'(편지·문서 개별 전달) | 'other' | null",
      "audience": "표현을 들은·읽은 사람(수와 관계: 예 '피해자 가족 1명', '기자 1명', '불특정 다수 게시판') 또는 null",
      "publicity": "공연성(불특정 또는 다수가 인식할 수 있는 상태) 판단: true | false | null(판단 안 함)",
      "publicity_basis": "'many'(다수·불특정 직접 인식) | 'spread'(전파가능성 법리로 인정) | 'no_spread'(소수·전파가능성 없음으로 부정) | 'confidential'(비밀유지 관계·직무상 비밀) | null",
      "fact_or_opinion": "'fact'(사실 적시) | 'opinion'(의견·가치판단·추상적 판단) | 'mixed' | null(판단 안 함)",
      "fact_note": "사실/의견 구별 근거 또는 null",
      "victim_identified": "피해자 특정 여부: true | false | null",
      "defamatory": "사회적 가치·평가를 저하시킬 만한 내용인가: true | false | null",
      "insulting": "모욕(경멸적 감정 표현) 해당: true | false | null",
      "falsity": "적시 사실이 허위인가: 'false'(허위) | 'true'(진실) | 'unproven'(허위 증명 부족) | 'mainly_true'(중요 부분 진실, 세부 과장) | null",
      "knew_falsity": "허위 인식(미필적 인식 포함): true | false | null",
      "intent_defame": "명예훼손 고의 인정: true | false | null",
      "slander_purpose": "제309조 '비방할 목적' 판단: true | false | null",
      "public_interest": "적시 사실이 공공의 이익에 관한 것인가(주로 공익이면 충분 포함): true | false | null",
      "public_interest_note": "공익성 판단 근거(공인·공적 관심사·사적 동기 혼재 등) 또는 null",
      "truth_or_belief": "제310조 진실성: 'true'(진실 증명) | 'reasonable_belief'(진실이라고 믿을 상당한 이유) | 'no'(둘 다 부정) | null",
      "art310_applies": "제310조로 위법성 조각 판단: true | false | null(판단 안 함)",
      "art20_applies": "제20조 정당행위(사회상규 등)로 위법성 조각 판단: true | false | null",
      "other_defense": "그 밖의 쟁점(고소 기간, 반의사불벌, 죄수, 공소장변경, 증거 등) 요약 또는 null",
      "holding": "이 쟁점에서 대법원 판단이 유죄 방향이면 'guilty', 무죄 방향이면 'not_guilty', 구성요건·위법성 판단이 아닌 다른 점(절차, 양형, 친고죄 고소 등)이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 '파기환송(심리미진)' 등을 적는다.",
      "holding_reason": "어느 요건 때문에 그 결론인지: 'no_publicity' | 'opinion' | 'not_identified' | 'not_defamatory' | 'not_false' | 'no_knowledge' | 'no_intent' | 'no_slander_purpose' | 'art310' | 'art20' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 명예훼손·모욕과 무관한 쟁점(같이 기소된 업무방해, 무고 등)은 issues에 넣지 않는다.
- 한 판결에 표현이 여러 개이고 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
