# 판례 구조화 추출 지침 (양도소득 양도가액·취득가액 산정 기준: 실지거래가액과 기준시가. 구 소득세법 제23조 제4항·제45조 제1항, 1995년 이후 소득세법 제96조·제97조·제114조)

목적: 대법원 판결을 읽고 '양도가액(또는 취득가액)을 실지거래가액으로 산정한 과세가 적법한가(또는 기준시가로 해야 하는가)' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
실지거래가액이 얼마인지(사실인정)만 다툰 쟁점, 필요경비 항목, 기준시가 자체의 산정 방법, 양도 해당 여부, 비과세만 다룬 쟁점은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 소득세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'basis'(실지거래가액·기준시가 중 어느 것으로 산정할지) | 'other'",
      "event_date": "양도일 YYYY-MM-DD 또는 null",
      "which": "'transfer'(양도가액) | 'acquisition'(취득가액) | 'both' | null",
      "assessed_basis": "과세관청이 쓴 기준: 'actual'(실지거래가액) | 'standard'(기준시가) | null",
      "decree_case": "시행령(또는 법률)이 실지거래가액에 의하도록 정한 사유(1년 미만 보유, 미등기, 투기거래, 대규모 거래, 납세자 실가 신고 등)에 해당한다고 판단되었는가: true | false | null",
      "decree_case_type": "해당 사유 요약 문자열 또는 null",
      "actual_known": "실지거래가액이 확인(증빙)되었는가: true | false | null",
      "actual_favorable": "실지거래가액으로 계산한 세액이 기준시가로 계산한 세액보다 납세자에게 유리(같거나 적음)한가: true | false | null",
      "taxpayer_filed_actual": "납세자가 스스로 실지거래가액으로 신고했는가: true | false | null",
      "holding": "대법원 판단이 '과세관청의 산정 기준이 적법'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'decree_case'(실가 사유 해당) | 'not_decree_case' | 'unfavorable'(실가가 납세자에게 불리해 한정위헌 취지상 불가) | 'not_known'(실가 불확인) | 'invalid_decree'(위임 범위 일탈 무효) | 'all_actual'(전면 실가 과세 시기) | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 양도가액·취득가액 또는 여러 자산의 결론이 다르면 쟁점을 나눈다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
- 작업용 임시 파일을 만들었다면 지운다. git 저장소는 건드리지 않는다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
