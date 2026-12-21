# 판례 구조화 추출 지침 (양도소득세 세율 적용: 소득세법 제104조, 시행령 제168조, 구 소득세법 제70조)

목적: 대법원 판결을 읽고 '과세관청이 양도소득세에 적용한 세율 구분(미등기양도자산 중과, 단기보유 세율, 비사업용 토지 중과, 1세대 다주택 중과, 주식 일반세율 등)이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null.
세율 구분과 무관한 쟁점은 kind 'other': 양도 해당 여부, 과세대상 자산 해당 여부, 양도가액·취득가액 산정, 1세대1주택 비과세, 감면, 부과제척기간, 경정청구 기간, 가산세, 종합소득 확정신고(1996년 이후 제70조) 등.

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
      "kind": "'rate'(세율 구분의 적용이 결론을 좌우) | 'other'",
      "event_date": "양도일 YYYY-MM-DD 또는 null (기간으로만 나오면 가장 이른 날, 연·월만 나오면 null)",
      "applied": "과세관청이 처분에서 적용한(또는 납세자가 신고하고 과세관청이 경정을 거부하여 유지한) 세율 구분: 'unregistered'(미등기양도자산 중과) | 'short_term'(단기보유 세율) | 'nonbusiness_land'(비사업용 토지 취급) | 'multi_house'(1세대 다주택 중과) | 'share_general'(중소기업 주식 10%가 아닌 주식 일반세율 20%) | 'foreign_asset'(국외자산 세율) | 'other'",
      "applied_rate": "판결문이 '처분이 적용한 세율'로 밝힌 단일 세율(%) 숫자 또는 null. 법원이 옳다고 본 세율, 원심이 고쳐 적용한 세율, 누진세율은 적지 않는다.",
      "asset": "법원이 인정한 양도 자산: 'real_estate'(토지·건물) | 'acquire_right'(부동산을 취득할 수 있는 권리: 분양권·입주권, 대금 청산 전 매수인 지위를 넘기고 계약에서 탈퇴한 경우) | 'other_real_right'(지상권·전세권·등기된 임차권) | 'domestic_share'(국내 주식·출자지분) | 'foreign_share'(국외자산인 주식·예탁증서) | 'other' | null. 매수인이 지위를 유지한 채 부동산 자체를 다시 판 경우는 'real_estate'.",

      "acq_registered": "[미등기] 양도 당시 양도자 명의로 그 자산의 취득에 관한 등기가 되어 있었는가: true | false | null",
      "reg_feasible": "[미등기] 양도자가 양도 당시 취득 등기를 할 수 있었다고 법원이 본 사정이 있는가(잔금을 완납하였거나 완납하면 바로 등기 가능, 잔금 전 선등기 특약, 잔금 일부만 남기고 중과 회피 의도로 미지급 등): true | false(대금 미청산 등으로 등기 자체가 불가능) | null",
      "statutory_exclusion": "[미등기] 법원이 인정한 시행령 제168조①(구 영 제121조의2) 제외 자산의 호: 'installment'(장기할부조건으로 취득, 계약조건상 등기 불가) | 'legal_bar'(법률 규정·법원 결정으로 등기 불가) | 'farmland'(비과세·감면 농지) | 'unpermitted_house'(건축허가를 받지 않아 등기 불가인 1세대1주택) | 'inherited_public'(상속등기 없이 공익사업 시행자에게 양도) | 'urban_dev'(도시개발사업 미종료 토지) | 'reserved_land'(체비지) | 'none'(주장되었으나 부정되거나 해당 없음이 명시) | null",
      "unavoidable": "[미등기] 조세회피·전매이득 등 투기 목적이 없고 등기하지 않은 책임을 양도자에게 추궁하기 가혹한 부득이한 사정을 법원이 인정하였는가: true | false | null",

      "acquisition_date": "[단기·다주택] 양도자 본인이 '당해 자산'을 취득한 날(법원 인정) YYYY-MM-DD 또는 null",
      "succession": "[단기] 'inheritance'(상속받은 자산) | 'spouse_gift'(배우자 이월과세 대상 증여자산) | null",
      "predecessor_acq_date": "[단기] succession이 있을 때 피상속인·증여자의 취득일 YYYY-MM-DD 또는 null",
      "holding_class": "[단기] 날짜가 없을 때 법원이 인정한 보유기간 구간: 'under1y' | '1to2y' | 'over2y' | null",
      "applied_holding": "[단기] 과세관청이 전제한 보유기간 구간: 'under1y' | '1to2y'(2001년 이전의 '2년 미만' 한 구간도 이것) | null",
      "is_housing": "[단기] 양도 자산이 주택·조합원입주권(2021. 6. 1. 이후 분양권 포함)인가: true | false | null",

      "land_use_met": "[비사업용] 법원이 본, 그 토지(쟁점 부분)가 소유기간 중 법령이 정한 기간 동안 본래 용도의 사업용 요건(농지의 재촌·자경, 임야의 재촌, 재산세 비과세·별도합산 대상 등 제104조의3① 각 호)을 충족하였는가: true | false(다툼 없이 전제된 경우 포함) | null(심리되지 않음)",
      "excuse_ground": "[비사업용] 법령상 사용 금지·제한, 건축물 멸실·철거 후 2년, 도시지역 편입 유예 등 '부득이한 사유로 비사업용으로 보지 않는' 규정(제104조의3②, 시행령 제168조의14, 시행규칙 제83조의5)의 요건 사실이 그 기간 기준까지 충족된다고 법원이 보았는가: true | false | null",
      "excuse_under_decedent": "[비사업용] 그 부득이한 사유가 피상속인 보유 중에 생겼고 양도자는 상속인인가: true | false | null",
      "other_part_nonbusiness": "[비사업용] 쟁점이 한 필지의 일부분이고, 같은 필지의 나머지 부분은 비사업용 토지인가: true | false | null",

      "applied_house_threshold": "[다주택] 과세관청이 적용한 중과가 1세대 2주택 중과이면 2, 3주택 이상 중과이면 3, 아니면 null",
      "house_count": "[다주택] 법원이 인정한, 양도 당시 그 1세대가 소유한 주택 수(양도 주택 포함, 장기임대주택 등 제외 주택 포함, 혼인 배우자 주택 포함). 법원이 소유를 부정한 주택은 세지 않는다. 숫자 또는 null",
      "general_house_count": "[다주택] 시행령 제167조의3① 각 호(장기임대주택 등)로 중과 대상에서 빠지는 주택을 제외하고 그 1세대가 소유한 나머지(일반) 주택 수(양도 주택 포함). 제외 주택이 없거나 판결문에 구분이 없으면 null",
      "transferred_special": "[다주택] 양도한 주택 자체가 그 제외 주택(장기임대주택 등)인가: true | false | null",
      "temporary_replacement": "[다주택] 주거 이전을 위한 대체주택 취득으로 투기 목적이 없고 종전 주택 양도까지의 기간이 사회통념상 일시적이라고 법원이 인정하였는가: true | false | null(심리되지 않음)",
      "marriage_date": "[다주택] 혼인으로 세대가 합쳐져 주택 수가 늘어난 경우 혼인일 YYYY-MM-DD 또는 null",
      "spouse_house_count": "[다주택] 혼인 당시 배우자가 보유하던 주택 수. 숫자 또는 null",
      "regulated_area": "[다주택] 양도 주택이 지정지역(2009. 3. 16.~2018. 3. 31.) 또는 조정대상지역(2018. 4. 1.~)에 있는가: true | false | null",

      "sme": "[주식] 발행법인이 법령상 기준시점(직전 사업연도 종료일 등 그때 시행령이 정한 시점)에 '대통령령이 정하는 중소기업'에 해당한다고 법원이 판단하였는가: true | false | null",
      "major_shareholder": "[주식] 양도자가 법령상 대주주인가: true | false | null",

      "holding": "과세관청이 적용한(유지한) 세율 구분이 적법하다는 판단이면 'lawful', 위법이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'category_applies' | 'category_not_apply' | 'statutory_exclusion' | 'unavoidable' | 'holding_period' | 'not_sme' | 'sme' | 'house_count' | 'remand_unexamined' | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 사실 필드에는 법원이 인정한 사실이나 하위 요건 판단만 적는다. '중과세율이 적용되는가' 같은 결론은 `holding`에만 적는다.
- 세율 구분이 다른 자산·부분의 결론이 다르면 쟁점을 나눈다(예: 한 필지 중 일부만 심리미진으로 환송).
- 조항의 위헌·위임 한계만 다툰 쟁점도 그 세율 구분이 적용된 처분의 적법 여부이므로 kind 'rate'로 적고, 판결문에 나온 사실 필드를 채운다.
- 납세자가 스스로 중과세율로 신고한 뒤 감액경정을 청구하여 거부된 사건은 `applied`에 그 신고한 세율 구분을 적고, holding은 '그 세율 구분의 적용이 적법한가'로 쓴다.
- `event_date`는 양도일이다. 판결문에 양도일이 없으면 null로 두고 `law_version`을 채운다. 선고일을 넣지 않는다.
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 해당 유형이 아닌 필드는 null.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
