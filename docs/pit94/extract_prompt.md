# 판례 구조화 추출 지침 (양도소득 과세대상 자산: 소득세법 제94조, 구 소득세법 제23조)

목적: 대법원 판결을 읽고 '양도한 자산이 양도소득세 과세대상 자산에 해당하여 양도소득세 부과처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
과세대상 자산 해당 여부와 무관한 쟁점(양도 해당 여부, 양도가액·취득가액 산정, 비과세·감면, 절차 등)은 kind 'other'.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {"law_explicit": "'구 소득세법(… 개정되기 전의 것)' 등 문자열 또는 null", "law_promulgation_no": "숫자 또는 null"},
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'asset'(과세대상 자산 해당 여부가 결론을 좌우) | 'other'",
      "event_date": "양도일 YYYY-MM-DD 또는 null",
      "asset": "'land_building'(토지·건물) | 'real_right'(부동산에 관한 권리: 부동산을 취득할 수 있는 권리(분양권·입주권), 지상권, 전세권, 등기된 부동산임차권) | 'listed_share'(상장·협회등록 주식) | 'unlisted_share'(비상장 주식·출자지분) | 'other_asset'(기타자산: 특정주식·부동산과다보유법인 주식, 시설물이용권·회원권, 사업용 자산과 함께 양도하는 영업권 등) | 'derivative'(파생상품) | 'other'",
      "major_shareholder": "asset이 listed_share일 때 양도자가 대주주(법령상 지분율·시가총액 기준)인가: true | false | null",
      "off_market": "asset이 listed_share일 때 장외에서 양도했는가: true | false | null",
      "registered": "asset이 real_right이고 부동산임차권이면 등기되었는가: true | false | null",
      "requirements_met": "asset이 other_asset(또는 시행령·고시로 범위를 정하는 자산)이면 그 법령상 요건(부동산 비율, 지분율, 함께 양도 등)을 충족하는가: true | false | null",
      "business_income": "그 양도로 인한 소득이 양도소득이 아니라 사업소득(부동산매매업·건설업 등)으로 보아야 하는가: true | false | null",
      "holding": "대법원 판단이 '양도소득세 부과처분 적법(과세대상)'이면 'lawful', '위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'taxable_asset' | 'not_listed_asset' | 'requirements_not_met' | 'business_income' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 한 판결에 여러 자산의 결론이 다르면 쟁점을 나눈다.
- 원고가 다투는 처분이 양도소득세가 아니라 종합소득세(사업소득)이면, 사업소득이 맞으면 holding은 그 종합소득세 처분 기준이 아니라 '양도소득 과세대상인가'에 대해 쓰지 말고 kind 'other'로 둔다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
