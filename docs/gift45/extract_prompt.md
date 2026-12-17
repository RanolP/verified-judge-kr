# 판례 구조화 추출 지침 (명의신탁재산 증여의제: 상속세및증여세법 제45조의2, 1997~2003년 제43조, 1996년 이전 상속세법 제32조의2)

목적: 대법원 판결을 읽고 명의신탁 증여의제 성립 여부 판단만 JSON으로 구조화한다. Lean 4 형식화 모델(권리이전 등기·명의개서 대상 재산, 실제소유자와 명의자 불일치, 명의신탁 합의, 조세회피목적, 예외 → 증여의제 성립·불성립)의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 상속세및증여세법(… 개정되기 전의 것)' 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "property_kind": "'stock'(주식·출자지분) | 'real_estate'(부동산) | 'other_registered'(그 밖에 등기·등록·명의개서 필요 재산) | 'unregistered'(명의개서 대상 아님: 예금 등) | null",
      "registration_date": "명의자 앞으로 명의개서·등기한 날(또는 증여의제일) YYYY-MM-DD 또는 null",
      "registration_kind": "'transfer'(명의자 앞 명의개서) | 'new_issue'(설립·유상증자로 명의자에게 신주 배정) | 'not_registered'(실제소유자가 취득 후 명의개서하지 않음: 2003년 이후 '명의개서 해태') | 'inheritance'(상속 후 피상속인 명의 방치) | 'other' | null",
      "owner_differs": "실제소유자와 명의자가 다른가(명의신탁 사실): true | false | null",
      "trust_agreement": "명의자와 합의·통정이 있었는가(명의자가 몰랐으면 false): true | false | null",
      "tax_avoidance_purpose": "조세회피목적이 있었다고 판단했는가: true | false | null. 판단 없으면 null",
      "avoidance_note": "조세회피목적 판단 근거(다른 주된 목적, 사소한 조세경감, 회피할 조세 없음 등) 또는 null",
      "real_name_act_property": "부동산실명법상 명의신탁 부동산이라 증여의제 대상에서 빠지는가: true | false | null",
      "security_transfer": "양도담보 등 다른 법률관계여서 명의신탁이 아닌가: true | false | null",
      "re_trust": "이미 증여의제된 주식의 매각대금으로 다시 취득한 주식·같은 주식의 재명의신탁 등 '같은 명의신탁 관계'로 다시 과세할 수 없다는 쟁점인가: true | false | null",
      "liable_party": "납세의무자(명의자 | 실제소유자 | 연대) 판단 또는 null",
      "holding": "대법원 판단이 '증여의제 성립(과세 적법)'이면 'deemed', '불성립(과세 위법)'이면 'not_deemed', 증여의제 요건이 아닌 다른 점(가액 산정, 제척기간, 가산세, 소송법)이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'no_trust' | 'no_agreement' | 'no_avoidance_purpose' | 'avoidance_purpose' | 'not_target_property' | 'real_name_act' | 're_trust' | 'all_met' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 증여의제 성립 여부와 무관한 쟁점(가액 산정만, 다른 조문)은 holding 'other'로 넣거나 생략한다.
- 여러 명의신탁을 한꺼번에 판단하면 결론이 같은 묶음을 한 쟁점으로 적는다.
- 날짜는 판결문에 적힌 것만. 계산해 넣었으면 note에 그렇다고 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인.
- 작업용 임시 파일을 만들었다면 지운다.
- 최종 응답은 처리 건수와 애매했던 판결·이유만 짧게.
