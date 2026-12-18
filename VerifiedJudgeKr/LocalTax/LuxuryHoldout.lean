import VerifiedJudgeKr.LocalTax.Luxury

/-!
# 사치성 재산 중과 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/lux13/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.LocalTax.Luxury.Holdout

open Verdict

/-- 81누118-1 (선고 19820914). 원고 가족은 상주한 일 없이 서울에 주소를 두고 휴일에 내왕했고, 양돈·양계는 일시적, 과수는 자가소비 정도여서 영농용 상시 주거가 아니라 휴양·위락용이며 관리인 거주는 일시적 방편이라고 본 원심을 지지. 부속건물까지 별장용 건축물에 포함한 것도 적법. 면적은 평 단위만 기재되어 null, 과세기준일 미기재. -/
def «81누118-1» : Facts := { date := 19820914, tax := some .property, category := some .villa, residential := some false }

/-- 83누32-1 (선고 19830524). 1구의 건물 여부는 외기분단성·용도성이나 등기가 아니라 전체로서 하나의 주거용으로 제공되는지로 가려야 하고, 정원·차고로 쓰인 신축 차고는 본건물과 1구로서 연면적 100평 초과 고급주택에 해당한다고 보았다. 차고를 독립 건물로 본 원심을 법리오해로 파기환송. 면적은 평 단위만 기재되어 null, 시가표준액 미기재. -/
def «83누32-1» : Facts := { date := 19830524, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached }

/-- 83누568-1 (선고 19840327). 연면적 104.03평, 과세시가표준액 21,908,718원으로 기준(100평, 1,500만원)을 초과하므로 여러 세대가 임차·공용하더라도 고급주택이라는 원심을 지지. 면적은 평 단위만 기재되어 building_area null. -/
def «83누568-1» : Facts := { date := 19840327, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached, value := some 21908718 }

/-- 84누263-1 (선고 19840925). 미사용 부분이 법령상 제한이 아니라 원고의 권리행사 태만이나 타인 침범·잠식 묵인에 의한 것이면 공부상 대지면적 전체가 부속대지이고, 공원용지 지정도 소유권 행사에 장애가 아니라고 본 원심을 지지. 건물 과세시가표준액은 지하실을 제외해도 18,998,000원. 건물면적은 평 단위만 기재되어 null. -/
def «84누263-1» : Facts := { date := 19820610, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached, landArea := some 104100, value := some 18998000, attachedLand := some true }

/-- 85누263-1 (선고 19850820). 건축물관리대장에 무도유흥음식점으로 등재되어 있고 현황이 영업장 실체를 갖춘 이상 일시 휴업 중이라도 고급오락장용 건축물이라고 본 원심을 지지. 지하 1층 851.11㎡가 고급오락장 부분(건물 전체 연면적 3,546.81㎡). 납기개시일 미기재. -/
def «85누263-1» : Facts := { date := 19850820, tax := some .property, category := some .entertainment, buildingArea := some 85111, entertainmentActual := some true }

/-- 86누271-1 (선고 19860708). 원고 토지(244.5평) 위 건물 3층을 타인이 카바레로 사용하면 연면적 대비 고급오락장 면적 비율 상당 토지가 중과 대상이고 토지·건물 동일인 소유는 요건이 아니라고 본 원심을 지지. 면적은 평 단위만 기재되어 null. -/
def «86누271-1» : Facts := { date := 19860708, tax := some .property, category := some .entertainment, entertainmentActual := some true, attachedLand := some true }

/-- 85누68-1 (선고 19860909). 골프연습장 시설은 매매목적물에서 제외되어 원고들은 나대지를 매수한 것이므로 중과 대상 골프연습장용 토지 취득이 아니라는 원심을 지지, 피고 상고기각. 간이시설이라 고급오락장이 아니라는 원심 이유는 법리오해이나 결론에 영향 없음. -/
def «85누68-1» : Facts := { date := 19860909, tax := some .acquisition, category := some .entertainment, attachedLand := some false }

/-- 85누732-1 (선고 19870210). 연건평 105평 6작(100평 초과), 과세표준금액 27,923,724원(1,500만원 초과)인 주거용 건물은 고급주택이고 지하실 내 물탱크·기름탱크 등은 연건평에서 공제할 구조물이 아니라고 본 원심을 지지. 판결은 '과세표준금액'이라 하여 시가표준액으로 명시하지 않아 value null, 면적은 평 단위만 기재. -/
def «85누732-1» : Facts := { date := 19840601, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached }

/-- 85누10-2 (선고 19870623). 원고가 1981.5.25. 경락취득한 토지를 연부매도하고 매수인에게 사용승낙하여 1982.7.1. 골프연습장이 설치되었으므로 취득 후 2년 내 고급오락장용 토지가 된 것으로 중세율 추징이 적법하다는 원심을 지지. -/
def «85누10-2» : Facts := { date := 19810525, tax := some .acquisition, category := some .entertainment }

/-- 87누678-1 (선고 19880209). 원고가 경락으로 취득한 대지 지분 환산면적은 654㎡로 662㎡에 미달하므로, 취득하지 못한 지분이 독립 경제적 가치가 없거나 원고가 사용권을 가지는 등 특별한 사정을 심리하지 않고 고급주택 일부 구분취득으로 중과한 원심은 심리미진·법리오해로 파기환송. 대법원 법리 방향은 특별한 사정이 없으면 중과 불가. -/
def «87누678-1» : Facts := { date := 19880209, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached, buildingArea := some 22655, landArea := some 65400 }

/-- 89누138-1 (선고 19891010). 주거 이외 용도 목적 승계취득 여부는 공부상 표시가 아니라 취득 당시 취득자 의사를 객관적·합리적으로, 중과 회피 사술 가능성까지 고려하여 판단한다. 이유설시가 다소 미흡하나 단서 해당 주장을 배척한 원심을 지지. -/
def «89누138-1» : Facts := { date := 19891010, tax := some .acquisition, category := some .luxuryHouse, changeOfUse := some false }

/-- 89누3922-1 (선고 19900125). 재개발로 영업이 부진해 휴업했으나 영업허가 유지를 위해 무도장 등 기본시설을 존치하고 휴업신고를 계속했다면 현황이 영업장 실체를 갖춘 고급오락장용 건축물이라고 본 원심을 지지. 고급오락장 부분 면적 1327.79㎡(지하 575.515㎡, 1층 292.5㎡, 2층 459.776㎡), 건물 연면적 4361.39㎡. -/
def «89누3922-1» : Facts := { date := 19900125, tax := some .property, category := some .entertainment, buildingArea := some 132779, entertainmentActual := some true }

/-- 89누3922-2 (선고 19900125). 사실상 현황에 따라 연면적 4361.39㎡, 고급오락장 면적 1327.79㎡로 보고 부속토지 862.8㎡ 중 면적비율 상당 262.67㎡만 고급오락장 부속토지로 보아 세액을 산출한 원심을 지지. -/
def «89누3922-2» : Facts := { date := 19900125, tax := some .property, category := some .entertainment, buildingArea := some 132779, landArea := some 26267, attachedLand := some true }

/-- 89누5638-1 (선고 19900713). 골프장용 토지의 지목변경 간주취득 시기는 골프장 조성공사 준공 시(1985.10.26.)이고 조성비·잔디식재비 등은 지목변경 비용으로서 골프장 토지 취득 비용이므로 중과세율 적용이 정당하다는 원심을 지지. 회원제 등록 여부는 판결에 없음. 과세표준 성격이 섞인 쟁점. -/
def «89누5638-1» : Facts := { date := 19851026, tax := some .acquisition, category := some .golf }

/-- 90누4921-1 (선고 19901211). 취득 직후 주택과 그 대지 부분을 제3자에게 매도하고, 건축허가 보완요구에 응하지 않아 반려된 뒤 나머지 대지마저 매도한 점에 비추어 주거 이외 용도 목적 취득으로 볼 수 없다는 원심을 지지. -/
def «90누4921-1» : Facts := { date := 19901211, tax := some .acquisition, category := some .luxuryHouse, changeOfUse := some false }

/-- 90누7845-1 (선고 19910222). 주택을 멸실시키기 위한 취득도 주거 이외 용도 목적 승계취득에 해당할 수 있으나, 원심은 취득 전후 사정상 그런 목적이 없었다고 인정한 것이므로 정당하다고 보아 상고기각. -/
def «90누7845-1» : Facts := { date := 19910222, tax := some .acquisition, category := some .luxuryHouse, changeOfUse := some false }

/-- 90누9513-1 (선고 19910510). 취득 당시 부속건물은 점포·사무실로 쓰였으므로 이를 제외한 나머지 면적만으로 고급주택 해당 여부를 판단한 원심을 지지하고 피고 상고기각(원고 승소 유지). 면적·가액은 판결에 기재 없음. -/
def «90누9513-1» : Facts := { date := 19910510, tax := some .acquisition, category := some .luxuryHouse }

/-- 91누11889-1 (선고 19920428). 취득 당시 시설·영업허가·영업 현황이 영업장 실체를 갖췄다면 건물주가 영업하지 않았거나 임차인이 시설했거나 의류판매장 목적으로 취득했거나 경제적 이익이 없었더라도 중과 대상이라고 보아 원심을 지지(원심의 개정 후 법령 적용 잘못은 결과에 영향 없음). -/
def «91누11889-1» : Facts := { date := 19890710, tax := some .acquisition, category := some .entertainment, entertainmentActual := some true }

/-- 92누930-1 (선고 19920922). 원고 은행이 룸싸롱 시설이 모두 철거된 상태에서 1990. 5. 3. 건물을 명도받고 소유권이전등기를 마쳤다. 영업 재개 상황이 아니었으므로 영업허가가 일시 존속했어도 고급오락장 취득이 아니라는 원심을 지지하고 피고 상고를 기각했다. -/
def «92누930-1» : Facts := { date := 19900503, tax := some .acquisition, category := some .entertainment, entertainmentActual := some false }

/-- 93누74-1 (선고 19930427). 원고가 1990. 8. 30. 부동산(대지 735㎡, 건물 4,076.11㎡)을 취득한 뒤 지하 1층 598.53㎡를 임대했고, 임차인이 1990. 10. 16.부터 플로어·음향·조명과 유리 구획 방 13개를 갖추고 손님이 춤추게 하며 영업했다. 목재 10평 이상 무도장이 없고 입장료를 받지 않아도 무도유흥음식점이라는 원심을 지지했다. 면적은 중과된 영업장 -/
def «93누74-1» : Facts := { date := 19900830, tax := some .acquisition, category := some .entertainment, buildingArea := some 59853, landArea := some 10711, entertainmentActual := some true }

/-- 93누74-2 (선고 19930427). 영업장소가 무도유흥음식점이면 무도장 부분이 아니라 영업장소용 건축물 전부(598.53㎡)와 부속토지(107.11㎡)가 중과대상이라는 원심을 지지했다. -/
def «93누74-2» : Facts := { date := 19900830, tax := some .acquisition, category := some .entertainment, buildingArea := some 59853, landArea := some 10711, entertainmentActual := some true, attachedLand := some true }

/-- 92누12667-1 (선고 19930525). 대 600㎡ 위 2층 주택(288.56㎡)과 정원으로 쓰인 인접 대 468㎡는 사실상 1구의 주택과 대지를 이루므로 대지면적이 662㎡를 초과한다. 과세시가표준액 1,500만 원 초과는 다툼이 없으나 구체 금액은 적혀 있지 않다. 인접 필지를 대지면적에서 제외해 고급주택이 아니라고 본 원심을 배척하고 파기했다. land_area는 두 필지 합계이다. -/
def «92누12667-1» : Facts := { date := 19930525, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached, buildingArea := some 28856, landArea := some 106800, attachedLand := some true }

/-- 92누15154-2 (선고 19930527). 목욕장 부분이 복합목욕탕의 실체를 갖춘 이상 허가 없이 특정회원에게만 이용시켜도 중과대상이라는 원심을 지지했다. -/
def «92누15154-2» : Facts := { date := 19930527, tax := some .acquisition, category := some .entertainment, entertainmentActual := some true }

/-- 93누7013-1 (선고 19940208). 주택 314.88㎡의 대지 1,763㎡ 중 1,102㎡를 분필해 1990. 12. 7. 자녀들에게 지분 증여했다. 분필토지가 여전히 정원으로 사실상 종전 토지의 일부로 쓰이면 대지 합계가 662㎡를 초과하고, 과세시가표준액 1,500만 원 초과(구체 금액은 적혀 있지 않음)로 고급주택이다. 대지 일부만 취득해도 구분취득으로 중과된다며, 건물·토지 소유자 동 -/
def «93누7013-1» : Facts := { date := 19901207, tax := some .acquisition, category := some .luxuryHouse, houseType := some .detached, buildingArea := some 31488, landArea := some 176300, attachedLand := some true }

/-- 93누21224-1 (선고 19950428). 북한강변 녹지지역에 있고 수영장·엘리베이터 등을 갖춘 오피스텔 개별실은 상시 주거용으로 쓰이지 않고(다툼 없음) 주말 위주로 간헐적으로 쓰였다. 업무용 취득의 특별한 사정에 관한 반증이 없는 한 별장 용도로 취득한 것으로 추정된다. 업무용이라 본 원심은 입증책임·채증법칙 오해 및 심리미진으로 파기됐다. 대법원 법리 방향(별장 추정)으로 heavy로 적었으나 -/
def «93누21224-1» : Facts := { date := 19950428, tax := some .acquisition, category := some .villa, residential := some false }

/-- 96누3258-1 (선고 19961210). 분양면적은 전용 232.16㎡, 공용 42.5308㎡, 지하주차장 35.7821㎡로 합계 310.4729㎡이다. 별동 지하주차장도 단지 내 부대시설로서 1구의 건물을 이루므로, 배타적 사용부분이 특정되지 않아도 공유면적으로 연면적에 포함된다(298㎡ 초과). 주차장 면적을 제외한 원심을 파기했다. 대금 완납은 1994. 8. 12.~10. 31. 사이로 원 -/
def «96누3258-1» : Facts := { date := 19961210, tax := some .acquisition, category := some .luxuryHouse, houseType := some .apartment, buildingArea := some 23216 }

/-- 97누9154-1 (선고 19970926). 지하 1층 점포(판결은 1,265.07㎡의 전용부분 전부라고 하면서 전용면적 847.34㎡, 객실 462.01㎡, 객실 31개라고도 적어 building_area는 null)에 반영구 구획된 2개 이상 객실은 있다. 그러나 유흥접객원이 없고 특수조명 등 유흥시설 없이 실제로는 단란주점 형태로 운영돼 룸살롱이 아니라는 원심을 지지했다. 유흥주점 영업허가 양수 -/
def «97누9154-1» : Facts := { date := 19970926, tax := some .acquisition, category := some .entertainment, entertainmentActual := some false }

/-- 97누7851-1 (선고 19971212). 개정 전 시행규칙(1993. 9. 10. 개정 전) 하에서 룸살롱은 격리된 객실이 설치된 것이면 족하고 유흥종사자 유무는 기준이 아니다. 밀폐 객실 9개를 둔 영업장을 룸살롱이라 본 원심을 지지했다(원고 상고 기각). -/
def «97누7851-1» : Facts := { date := 19971212, tax := some .acquisition, category := some .entertainment, entertainmentActual := some true }

/-- 96누8789-2 (선고 19980529). 분양면적은 전용 241.97㎡, 공유 55.681㎡, 공용주차장 4.904㎡로 합계 302.555㎡이다. 독점·배타적 사용 여부와 무관하게 주차장도 공유면적에 포함된다. 원고 회사의 취득시기는 가사용승인일(1993. 7. 12.)이고 감축약정은 그 뒤라 영향이 없다. 원심(고급주택)을 지지했다. -/
def «96누8789-2» : Facts := { date := 19930712, tax := some .acquisition, category := some .luxuryHouse, houseType := some .apartment, buildingArea := some 24197 }

/-- 96누8789-3 (선고 19980529). 1993. 8. 주차장 면적을 4.904㎡에서 0.304㎡로 줄이는 약정을 했다. 그러나 공용부분은 전유부분과 분리 처분할 수 없고 구조상·이용상 독립성도 없어 약정은 무효이므로 원고 2의 아파트도 고급주택이다. 원고 2의 잔금 지급은 1993. 12. 21.이나 취득일로 명시되지 않아 event_date는 null이다. -/
def «96누8789-3» : Facts := { date := 19980529, tax := some .acquisition, category := some .luxuryHouse, houseType := some .apartment, buildingArea := some 24197 }

/-- 96누12634-3 (선고 19980626). 골프장 토지는 조성공사 준공 시 유원지로 지목변경되어 간주취득되고, 조성비·잔디 식재비 등은 과세표준이며 골프장용 토지 취득을 위한 것이어서 중과세율이 적용된다는 원심을 지지했다. 회원제 등록 여부는 판결에 적혀 있지 않다. -/
def «96누12634-3» : Facts := { date := 19980626, tax := some .acquisition, category := some .golf }

/-- 97누2245-3 (선고 19990903). 원고는 1993. 6. 1. 회원제 골프장으로 등록·개장했다. 미등기 임목 식재비는 지목변경 비용으로 중과되지만, 입목법상 등기된 입목이면 별개 물건이어서 골프장용 토지 취득으로 중과할 수 없다. 입목 해당 여부를 심리하지 않고 중과를 인정한 원심을 파기했다. -/
def «97누2245-3» : Facts := { date := 19990903, tax := some .acquisition, category := some .golf, memberGolf := some true }

theorem «81누118-1_ok» : calibrated «81누118-1» = heavy := by decide
theorem «83누32-1_ok» : calibrated «83누32-1» = heavy := by decide
theorem «83누568-1_ok» : calibrated «83누568-1» = heavy := by decide
theorem «84누263-1_ok» : calibrated «84누263-1» = heavy := by decide
theorem «85누263-1_ok» : calibrated «85누263-1» = heavy := by decide
theorem «86누271-1_ok» : calibrated «86누271-1» = heavy := by decide
theorem «85누68-1_ok» : calibrated «85누68-1» = notHeavy := by decide
theorem «85누732-1_ok» : calibrated «85누732-1» = heavy := by decide
theorem «85누10-2_ok» : calibrated «85누10-2» = heavy := by decide
theorem «87누678-1_fail» : calibrated «87누678-1» ≠ undetermined := by decide
theorem «89누138-1_ok» : calibrated «89누138-1» = heavy := by decide
theorem «89누3922-1_ok» : calibrated «89누3922-1» = heavy := by decide
theorem «89누3922-2_ok» : calibrated «89누3922-2» = heavy := by decide
theorem «89누5638-1_ok» : calibrated «89누5638-1» = heavy := by decide
theorem «90누4921-1_ok» : calibrated «90누4921-1» = heavy := by decide
theorem «90누7845-1_ok» : calibrated «90누7845-1» = heavy := by decide
theorem «90누9513-1_fail» : calibrated «90누9513-1» ≠ notHeavy := by decide
theorem «91누11889-1_ok» : calibrated «91누11889-1» = heavy := by decide
theorem «92누930-1_ok» : calibrated «92누930-1» = notHeavy := by decide
theorem «93누74-1_ok» : calibrated «93누74-1» = heavy := by decide
theorem «93누74-2_ok» : calibrated «93누74-2» = heavy := by decide
theorem «92누12667-1_ok» : calibrated «92누12667-1» = heavy := by decide
theorem «92누15154-2_ok» : calibrated «92누15154-2» = heavy := by decide
theorem «93누7013-1_ok» : calibrated «93누7013-1» = heavy := by decide
theorem «93누21224-1_ok» : calibrated «93누21224-1» = heavy := by decide
theorem «96누3258-1_fail» : calibrated «96누3258-1» ≠ heavy := by decide
theorem «97누9154-1_ok» : calibrated «97누9154-1» = notHeavy := by decide
theorem «97누7851-1_ok» : calibrated «97누7851-1» = heavy := by decide
theorem «96누8789-2_fail» : calibrated «96누8789-2» ≠ heavy := by decide
theorem «96누8789-3_fail» : calibrated «96누8789-3» ≠ heavy := by decide
theorem «96누12634-3_ok» : calibrated «96누12634-3» = heavy := by decide
theorem «97누2245-3_fail» : calibrated «97누2245-3» ≠ undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «81누118-1_literal» : literal «81누118-1» = heavy := by decide
theorem «83누32-1_literal» : literal «83누32-1» = heavy := by decide
theorem «83누568-1_literal» : literal «83누568-1» = heavy := by decide
theorem «84누263-1_literal» : literal «84누263-1» = heavy := by decide
theorem «85누263-1_literal» : literal «85누263-1» = heavy := by decide
theorem «86누271-1_literal» : literal «86누271-1» = heavy := by decide
theorem «85누68-1_literal» : literal «85누68-1» = notHeavy := by decide
theorem «85누732-1_literal» : literal «85누732-1» = heavy := by decide
theorem «85누10-2_literal» : literal «85누10-2» = heavy := by decide
theorem «87누678-1_literal_fails» : literal «87누678-1» ≠ undetermined := by decide
theorem «89누138-1_literal» : literal «89누138-1» = heavy := by decide
theorem «89누3922-1_literal» : literal «89누3922-1» = heavy := by decide
theorem «89누3922-2_literal» : literal «89누3922-2» = heavy := by decide
theorem «89누5638-1_literal» : literal «89누5638-1» = heavy := by decide
theorem «90누4921-1_literal» : literal «90누4921-1» = heavy := by decide
theorem «90누7845-1_literal» : literal «90누7845-1» = heavy := by decide
theorem «90누9513-1_literal_fails» : literal «90누9513-1» ≠ notHeavy := by decide
theorem «91누11889-1_literal» : literal «91누11889-1» = heavy := by decide
theorem «92누930-1_literal» : literal «92누930-1» = notHeavy := by decide
theorem «93누74-1_literal» : literal «93누74-1» = heavy := by decide
theorem «93누74-2_literal» : literal «93누74-2» = heavy := by decide
theorem «92누12667-1_literal» : literal «92누12667-1» = heavy := by decide
theorem «92누15154-2_literal» : literal «92누15154-2» = heavy := by decide
theorem «93누7013-1_literal» : literal «93누7013-1» = heavy := by decide
theorem «93누21224-1_literal» : literal «93누21224-1» = heavy := by decide
theorem «96누3258-1_literal_fails» : literal «96누3258-1» ≠ heavy := by decide
theorem «97누9154-1_literal» : literal «97누9154-1» = notHeavy := by decide
theorem «97누7851-1_literal» : literal «97누7851-1» = heavy := by decide
theorem «96누8789-2_literal_fails» : literal «96누8789-2» ≠ heavy := by decide
theorem «96누8789-3_literal_fails» : literal «96누8789-3» ≠ heavy := by decide
theorem «96누12634-3_literal» : literal «96누12634-3» = heavy := by decide
theorem «97누2245-3_literal_fails» : literal «97누2245-3» ≠ undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("81누118-1", «81누118-1», heavy),
  ("83누32-1", «83누32-1», heavy),
  ("83누568-1", «83누568-1», heavy),
  ("84누263-1", «84누263-1», heavy),
  ("85누263-1", «85누263-1», heavy),
  ("86누271-1", «86누271-1», heavy),
  ("85누68-1", «85누68-1», notHeavy),
  ("85누732-1", «85누732-1», heavy),
  ("85누10-2", «85누10-2», heavy),
  ("87누678-1", «87누678-1», undetermined),
  ("89누138-1", «89누138-1», heavy),
  ("89누3922-1", «89누3922-1», heavy),
  ("89누3922-2", «89누3922-2», heavy),
  ("89누5638-1", «89누5638-1», heavy),
  ("90누4921-1", «90누4921-1», heavy),
  ("90누7845-1", «90누7845-1», heavy),
  ("90누9513-1", «90누9513-1», notHeavy),
  ("91누11889-1", «91누11889-1», heavy),
  ("92누930-1", «92누930-1», notHeavy),
  ("93누74-1", «93누74-1», heavy),
  ("93누74-2", «93누74-2», heavy),
  ("92누12667-1", «92누12667-1», heavy),
  ("92누15154-2", «92누15154-2», heavy),
  ("93누7013-1", «93누7013-1», heavy),
  ("93누21224-1", «93누21224-1», heavy),
  ("96누3258-1", «96누3258-1», heavy),
  ("97누9154-1", «97누9154-1», notHeavy),
  ("97누7851-1", «97누7851-1», heavy),
  ("96누8789-2", «96누8789-2», heavy),
  ("96누8789-3", «96누8789-3», heavy),
  ("96누12634-3", «96누12634-3», heavy),
  ("97누2245-3", «97누2245-3», undetermined)
]

end VJK.LocalTax.Luxury.Holdout
