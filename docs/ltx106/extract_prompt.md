# 판례 구조화 추출 지침 (토지 과세대상 구분: 지방세법 제106조, 구 제182조(2005~2010), 구 제234조의15)

목적: 대법원 판결을 읽고 '토지분 재산세(2004년까지는 종합토지세)에서 그 토지를 종합합산·별도합산·분리과세 가운데 어느 것으로 구분해야 하는가, 그래서 과세관청이 적용한 구분에 따른 처분이 적법한가' 판단만 JSON으로 구조화한다.
Lean 4 형식화 모델의 요건을 보정하고 결론을 theorem으로 재현하는 데 쓴다. 판결문에 적힌 사실만 옮기고, 없으면 null. 추측해서 채우지 않는다.

다음은 kind 'other'로 둔다(사실 필드는 전부 null, holding은 'other'로 두어도 된다).
- 과세대상 구분과 무관한 쟁점: 납세의무자(사실상 소유자 등. 2005년 전의 구 지방세법 제182조는 재산세 납세의무자 조문이다), 비과세·감면·조례 경감 면적, 과세표준(시가표준액·개별공시지가·적용비율), 세율 자체, 납세고지·세액조정 등 절차, 신의칙·소급과세, 위임입법의 효력만 다툰 쟁점.
- 취득세·등록세(중과 포함) 등 다른 세목 쟁점. 참조조문의 구 지방세법 제106조(취득세 비과세), 구 시행령 제101조·제102조(등록세 중과)는 이 영역이 아니다.
- 골프장·별장·고급오락장용 토지인지(법 제112조 제2항, 현행 제13조 제5항 해당 여부)만 다툰 쟁점, 주택(2005년 이후 주택분 재산세)인지만 다툰 쟁점.

판결 파일(markdown)에는 frontmatter, `## 판시사항`, `## 판결요지`, `## 참조조문`, `## 참조판례`, `## 판례내용`(전문)이 있다. 전문까지 읽는다.

판결 하나마다 JSON 객체 하나, 결과는 JSON 배열로 지정 파일에 쓴다(UTF-8, ensure_ascii=False, indent=1).

```json
{
  "case": "사건번호", "date": "YYYY-MM-DD", "file": "파일명",
  "outcome": "상고기각 | 파기환송 | 파기자판 | 기타",
  "law_version": {
    "law_explicit": "'구 지방세법(… 개정되기 전의 것)' 등 문자열 또는 null",
    "law_promulgation_no": "그 개정 법률 공포번호(숫자) 또는 null",
    "decree_explicit": "'구 지방세법 시행령(… 개정되기 전의 것)' 문자열 또는 null",
    "decree_before_date": "판결이 적용한 구 시행령의 '개정되기 전' 개정 공포일 YYYY-MM-DD(여럿이면 가장 늦은 것). 구 시행령 표기가 없으면 구 법의 '개정되기 전' 공포일. 둘 다 없으면 null"
  },
  "issues": [
    {
      "id": "1, 2, ...",
      "summary": "쟁점 한 줄",
      "kind": "'class'(종합합산·별도합산·분리과세 구분이 결론을 좌우) | 'other'",
      "event_date": "과세기준일 YYYY-MM-DD. 판결이 과세연도만 적으면 그 해 06-01(과세기준일은 매년 6월 1일). 여러 해면 가장 늦은 해. 연도도 없으면 null",
      "assessed_class": "다투어진 처분이 그 토지에 적용한 구분: 'general'(종합합산) | 'special'(별도합산) | 'separate'(분리과세) | null(판결문에 없음)",
      "land": "법원이 인정한 그 토지의 현황·종류. 'building'(공장용이 아닌 건축물의 부속토지, 건축 중·건축 예정 포함) | 'farmland'(전·답·과수원) | 'forest'(임야) | 'factory'(공장용 건축물의 부속토지라고 주장·인정된 토지) | 'power'(전기사업자의 발전·송전·변전 시설 관련 토지) | 'listed_special'(시행령이 별도합산과세대상으로 열거한 토지: 차고·자동차정비사업장·운전학원·야적장·터미널(구법) 등이라고 주장된 토지) | 'listed_separate'(시행령이 분리과세대상으로 열거한 그 밖의 사업용 토지: 공사·공단 공급용, 개발사업용, 염전, 매립지 등이라고 주장된 토지) | 'bare'(나대지 등 위 어디에도 해당한다는 주장이 없는 토지) | null",

      "completed": "land가 building·factory일 때 과세기준일 현재 완공된(사용승인·사실상 사용) 건축물이 있는가: true | false | null",
      "under_construction": "과세기준일 현재 실제로 건축공사에 착수해 건축 중인가(완공 전): true | false | null. 모델하우스·자재 방치만 있고 공사 진척이 없으면 false",
      "halt_months": "과세기준일 현재 공사가 중단된 기간(개월, 정수). 판결이 '6월 이상'이라고만 하면 6. 중단이 없거나 안 적혀 있으면 null",
      "halt_justified": "공사 중단에 정당한 사유가 있다고 법원이 보았는가: true | false | null",
      "period_expired": "과세기준일 현재 건축기간(허가·신고상 공사기간)이 지났는가: true | false | null",
      "permitted": "건축허가·사용승인 등 관계 법령상 필요한 허가 등을 받은 건축물인가(무허가·사용승인 없이 사용이면 false): true | false | null",
      "building_value": "건축물의 시가표준액(원, 정수) 또는 null",
      "land_value": "그 부속토지의 시가표준액(원, 정수) 또는 null",
      "value_ratio_below": "금액 없이 '건축물 시가표준액이 부속토지 시가표준액의 일정 비율(100분의 10·3·2)에 미달한다'는 인정만 있으면 true, 미달하지 않는다는 인정이면 false, 언급 없으면 null",
      "residential": "그 건축물(해당 부분)이 주거용인가: true | false | null",
      "floor_area": "건축물 바닥면적(㎡, 정수로 버림) 또는 null",
      "land_area": "다투어진 부속토지 면적(㎡, 정수로 버림) 또는 null",
      "zone": "용도지역: 'exclusive_residential'(전용주거·주거전용) | 'commercial'(상업·준주거) | 'general_residential'(일반주거·주거) | 'industrial'(공업·준공업) | 'green'(녹지) | 'unplanned'(도시지역 안 미계획·미지정) | 'non_urban'(도시지역·도시계획구역 밖) | null",

      "actually_farmed": "land가 farmland일 때 과세기준일 현재 실제 경작(영농)에 쓰이고 있는가: true | false | null",
      "owner": "farmland의 소유자: 'individual'(개인) | 'farm_corp'(영농조합법인·농업회사법인 등 농업법인) | 'clan'(종중) | 'welfare'(사회복지사업자, 복지시설 소비용) | 'rural_corp'(농어촌공사·농업기반공사·농어촌진흥공사, 농가 공급용) | 'reclaim_corp'(매립·간척으로 취득한 법인) | 'other'(그 밖의 법인·단체) | null",
      "resident_farmer": "owner가 individual일 때 농지 소재지(연접 시·군·구 또는 20km 이내)에 6월 이상 주민등록을 두고 사실상 거주하며 영농 목적으로 소유하는가(2001년까지의 요건): true | false | null",
      "urban": "farmland: 특별시·광역시(직할시, 군 제외)·시(읍·면 제외)의 도시지역(도시계획구역) 안인가. forest: 도시지역(도시계획구역) 안인가: true | false | null",
      "green_zone": "farmland·forest가 개발제한구역 또는 녹지지역 안인가: true | false | null",

      "forest_kind": "land가 forest일 때: 'managed'(보전산지·보전임지·특수개발지역 등에서 산림경영계획(영림계획) 인가를 받아 시업 중) | 'heritage'(문화재보호구역 등) | 'park'(자연공원 자연환경지구) | 'clan'(종중 소유) | 'restricted'(개발제한구역, 군사시설 제한보호구역, 접도구역, 철도보호지구, 도시공원, 홍수관리구역(연안구역) 안) | 'water_source'(상수원보호구역 안) | 'none'(위 어디에도 해당하지 않음) | null",
      "owned_since": "forest 또는 종중·사회복지사업자 농지에서 현재 소유자가 그 토지를 취득한 날 YYYY-MM-DD 또는 null",
      "acquisition": "그 취득 원인: 'inherit'(상속) | 'merger'(법인 합병) | 'other' | null",

      "manufacturing": "land가 factory일 때 그 건축물에서 물품의 제조·가공을 하는가. 자동차정비 등 수선만 하면 false: true | false | null",
      "separate_zone": "factory가 공장용지 분리과세 지역(군·읍·면 지역, 산업단지, 공업지역)에 있는가: true | false | null",
      "within_standard_area": "factory 부속토지가 공장입지기준면적 범위 안인가: true | false | null",

      "power_approval": "land가 power일 때 그 토지 취득의 근거: 'approved'(전원개발사업 실시계획에 대한 주무장관 승인을 얻어 취득) | 'exempt'(승인이 면제되는 전원개발사업으로 승인 없이 취득) | 'pre_act'(전원개발에 관한 특례법 시행(1979. 1. 1.) 전에 취득, 담장·철조망 경계구역 안) | 'none'(전원개발사업과 무관하게 취득) | null",
      "site_use": "power 토지의 이용: 'facility'(발전·송전·변전 시설 자체가 들어선 토지) | 'indispensable'(시설 자체는 없으나 법령상 확보가 강제되는 등 시설의 가동·운영에 필수불가결한 토지) | 'related'(그 밖에 시설과 관련만 있는 토지: 나대지, 보안용 임야, 공원 등) | null",

      "item_subject": "land가 listed_special·listed_separate일 때, 주장된 시행령 해당 호가 정한 '주체와 근거 법령·사업'(예: 한국토지공사, 도시개발법에 따른 도시개발사업의 시행자, 자동차관리사업 등록자)에 해당하는가: true | false | null",
      "item_use": "그 호가 정한 '용도·목적·기간·면적'(예: 타인에게 공급할 목적, 그 사업에 제공, 직접 사용, 준공 후 4년 이내, 최저면적기준 1.5배 이내)을 충족하는가: true | false | null",

      "holding": "대법원 판단이 '과세관청이 적용한 구분이 맞아 처분 적법'이면 'lawful', '구분이 틀려 처분 위법'이면 'unlawful', 심리미진으로 미정이면 'undetermined', 그 밖이면 'other'. 파기환송은 대법원 법리 방향으로 쓰고 note에 적는다.",
      "holding_reason": "'general'(종합합산이 맞다) | 'special'(별도합산이 맞다) | 'separate'(분리과세가 맞다) | 'other'",
      "holding_note": "판단 요약 2~4문장. 원심의 어떤 판단을 지지·배척했는지 포함.",
      "legal_rules": ["판결이 선언한 일반 법리"]
    }
  ],
  "quote": "판결요지 핵심 문장 1~2개 인용(최대 400자) 또는 null"
}
```

주의:
- 사실 필드에는 법원이 인정한 사실과 하위 요건 판단만 적는다. '분리과세대상에 해당한다' 같은 결론은 holding·holding_reason에만 적고 사실 필드에 옮기지 않는다. item_subject·item_use는 그 호의 주체 요건과 용도 요건을 따로 적는 칸이다. 판결이 어느 쪽을 부정했는지 모르면 null.
- 한 판결에서 토지 부분마다 사실이나 결론이 다르면 쟁점을 나눈다(예: 시설 부지 / 필수불가결한 토지 / 그 밖의 토지). 같은 토지에 대한 여러 주장이 같은 사실·같은 결론이면 쟁점 하나로 적는다.
- assessed_class는 처분이 실제로 적용한 구분이다. 판결문에 드러나지 않으면 null(원고 주장의 반대라고 추측해 채우지 않는다).
- 법원이 사실로 인정·부정한 것은 null로 두지 말고 해당 필드에 적는다. 다툼 없이 전제된 사실(예: 완공된 건물이 있음)도 판결문에 있으면 적는다.
- 금액·면적·날짜는 판결문에 숫자가 있을 때만 적는다.
- 다 쓴 뒤 `python3 -c "import json;print(len(json.load(open('출력파일'))))"`로 파싱 확인. 모든 쟁점에 위 키가 다 있어야 한다(해당 없으면 null).
