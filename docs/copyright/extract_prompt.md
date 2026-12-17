# 판례 구조화 추출 지침 (저작권법: 저작물성, 저작권 침해, 저작재산권 제한, 형사처벌)

목적: 대법원 판결(형사·민사)을 읽고 저작권 침해 성립 판단만 JSON으로 구조화한다. Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실과 판단만 옮기고, 없으면 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명", "kind": "형사 | 민사",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": "참조조문의 '구 저작권법(… 개정되기 전의 것)' 문자열과 공포번호, 또는 null",
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "work_type": "'어문' | '음악' | '미술' | '건축' | '사진' | '영상' | '도형' | '컴퓨터프로그램' | '편집' | '2차적' | '데이터베이스' | '기타' | null",
      "act_date": "침해행위일 YYYY-MM-DD(기간이면 시작일) 또는 null",
      "originality": "저작물성(인간의 사상·감정을 창작적으로 표현) 판단: true | false | null(판단 안 함)",
      "originality_note": "근거(아이디어/표현 구분, 기능적·사실적 표현, 흔한 표현, 선택·배열의 창작성 등) 또는 null",
      "plaintiff_owns": "원고·고소인이 저작권자(저작자, 업무상저작물, 양도·이용허락 등)인가: true | false | null",
      "ownership_note": "또는 null",
      "access": "의거관계(원저작물에 접근·이용) 인정: true | false | null",
      "substantial_similarity": "창작적 표현 부분 사이의 실질적 유사성: true | false | null",
      "similarity_note": "비교 대상과 결론 근거 또는 null",
      "act_type": "'복제' | '공연' | '공중송신' | '전시' | '배포' | '대여' | '2차적저작물작성' | '방조' | '기타' | null",
      "act_falls": "그 행위가 법이 정한 이용행위(복제·전송 등)에 해당하는가: true | false | null",
      "license": "이용허락·권리소진 등 정당한 권한: true | false | null",
      "exception": "저작재산권 제한 조항 이름(제23~35조의5: 재판절차, 학교교육, 시사보도, 인용(제28조), 사적이용(제30조), 공정이용(구 제35조의3, 현 제35조의5) 등) 또는 null",
      "exception_applies": "true | false | null",
      "exception_note": "제한 조항 판단 근거(정당한 범위, 주종관계, 출처, 영리성 등) 또는 null",
      "term_expired": "보호기간 만료 판단: true | false | null",
      "moral_right": "저작인격권(성명표시·동일성유지·공표) 쟁점이면 'attribution' | 'integrity' | 'disclosure', 아니면 null",
      "intent": "형사: 고의 인정 true | false | null",
      "complaint_ok": "형사: 친고죄 고소 요건 충족 true | false | null(쟁점 아님)",
      "holding": "이 쟁점에서 대법원 판단이 침해(형사는 유죄) 방향이면 'infringe', 비침해(무죄) 방향이면 'no_infringe', 침해 성립 요건이 아닌 다른 점(손해액, 절차, 관할, 죄수 등)이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'not_original' | 'not_owner' | 'no_access' | 'not_similar' | 'not_use_act' | 'licensed' | 'exception' | 'term' | 'no_intent' | 'complaint' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 저작권 침해와 무관한 쟁점(같이 다툰 상표·부정경쟁, 손해배상액 산정만)은 'other'로 하거나 넣지 않는다.
- 저작물이 여럿이고 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
