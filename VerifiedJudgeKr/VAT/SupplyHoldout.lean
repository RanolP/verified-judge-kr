import VerifiedJudgeKr.VAT.Supply

/-!
# 재화의 공급 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/vat6/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.VAT.Supply.Holdout

open Verdict

/-- 82누86-1 (선고 19830628). 양도계약이 목적물별로 개별적으로 이루어질 수 있더라도 양도시기는 동일해야 하므로, 기계설비·비품만 먼저 양도하고 공장건물은 임대하였다가 뒤에 매도한 것은 포괄적 사업양도가 아니라 특정재화의 개별적 승계라고 보았다. 이를 비과세 사업양도로 본 원심을 법리오해로 파기했다(파기환송). -/
def «82누86-1» : Facts := { date := 19780120, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 82누86-2 (선고 19830628). 사업의 양도(제6조 제6항)와 사업의 폐지(제6조 제4항)는 의의와 효과에서 구별되어야 하고, 기계설비·비품을 부가가치세법 시행 전에 취득했다는 원심 인정은 근거가 없어 사실오인이라고 보았다. -/
def «82누86-2» : Facts := { date := 19830628, cause := some .closureRemaining, business := some true }

/-- 83누104-1 (선고 19831025). 한 점포를 구분하여 시계·귀금속 소매업을 하다가 귀금속 소매업의 재고품, 비품, 채무 등 권리·의무 일체를 포괄 양도한 것은 부가가치세법상 사업의 양도(특별소비세법상 판매업의 포괄승계)로서 과세할 수 없다는 원심을 지지했다. 폐업신고·신규등록 등 행정절차는 결론에 영향이 없다. -/
def «83누104-1» : Facts := { date := 19811031, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 83누683-1 (선고 19840327). 구 시행령 제14조 제4호가 경매를 재화의 공급 원인으로 열거하고 있으므로 경매는 과세거래임이 명백하고, 경락대금과 원고 채무가 상계 처리되었다고 달리 볼 것이 아니라며 원심을 지지했다. -/
def «83누683-1» : Facts := { date := 19840327, cause := some .auction, consideration := some true }

/-- 84누279-1 (선고 19850514). 원고는 계속 주택신축판매업을 영위한 부동산매매업자로서 경기침체로 일시적·잠정적으로 임대한 것은 그 실질에 영향이 없고, 그 후 분양분은 자가공급이 아니라 재화의 공급으로 과세된다는 원심을 지지했다. -/
def «84누279-1» : Facts := { date := 19850514, cause := some .sale, business := some true, consideration := some true }

/-- 84누330-1 (선고 19850924). 경매에 의해 재화가 인도되는 경우 공급자는 소유자이고 경매법원은 실시기관에 불과하다며 소유자인 원고에 대한 부과를 적법하다고 본 원심을 지지했다. 경락 당시 폐업 상태라는 증거가 없어 사업자가 아니라는 주장도 배척했다. -/
def «84누330-1» : Facts := { date := 19850924, cause := some .auction, business := some true, consideration := some true }

/-- 84누640-1 (선고 19851008). 임대인 지위와 숙박업 건물·부지·집기·비품 일체를 양도하고 은행채무까지 인수시켰다면 사업에 관한 모든 권리·의무의 포괄적 승계로서 사업의 양도에 해당하고, 폐업신고·신규허가·상호변경은 행정절차적 문제로 고려대상이 아니라고 보아 사업양도가 아니라고 한 원심을 파기했다. -/
def «84누640-1» : Facts := { date := 19820901, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 85누517-1 (선고 19851126). 사업자인 원고들이 사업폐지 전에 재개발 사업시행자에게 수용절차에 따라 건물을 양도한 것은 구 시행령 제14조 제4호의 재화의 공급으로 과세대상이라는 원심을 지지했다. 무상공급이라거나 임대업 권리·의무가 포괄승계되었다는 주장은 원심 인정 사실과 달라 배척했다. -/
def «85누517-1» : Facts := { date := 19810415, cause := some .expropriation, business := some true, consideration := some true, comprehensive := some false }

/-- 85누763-1 (선고 19860121). 원고가 부동산임대업 자체를 양수한 것이 아니라 그 사업에 제공되던 대지·건물만 매수한 것이므로 사업의 포괄적 양도가 아니고, 이를 사업양도로 보아 매입세액 공제를 부인한 처분은 위법하다는 원심을 지지했다(원고 승소). -/
def «85누763-1» : Facts := { date := 19830803, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 85누586-1 (선고 19860909). 주요자재는 상대방이 제공한 원사이고 염료·수지·봉제사는 임가공에 부수되는 재화로서 가공용역에 포함되므로 원단제조 납품거래는 재화가 아닌 용역의 공급이라는 원심을 지지했다. -/
def «85누586-1» : Facts := { date := 19860909, cause := some .sale, business := some true, consideration := some true }

/-- 86누4-1 (선고 19871208). 사업과 관련하여 취득한 재화를 사용인 등이 사업과 직접 관련없이 개인목적으로 사용·소비하고 대가를 받지 않거나 현저히 낮은 대가를 받은 것이므로 제6조 제3항, 시행령 제16조 제1항의 재화의 공급(의제)에 해당한다는 원심을 지지했다. 용역의 공급·사택 제공의 부수공급이라는 주장, 1980.12.31. 개정 전 시행령 제14조상 대가 요건 주장도 배척했다. -/
def «86누4-1» : Facts := { date := 19871208, cause := some .selfSupply, business := some true, consideration := some false }

/-- 88누7231-1 (선고 19890411). 원고는 숙박업이나 다른 건축·부동산거래를 한 적이 없고 자금난으로 공사 초기에 건축물 권리를 일괄 양도하고 양수 회사가 공사대금채무를 인수한 것이므로, 사업자로서 재화를 공급한 경우에 해당하지 않는다는 원심을 지지했다. -/
def «88누7231-1» : Facts := { date := 19890411, cause := some .sale, business := some false, consideration := some true }

/-- 89누7351-2 (선고 19900427). 과세관청은 원고를 부동산임대사업자로서 임대용 건물을 양도한 재화의 공급으로 보아 과세했는데, 원심이 이 점을 판단하지 않고 원고가 부동산매매업자가 아니라는 이유로 처분을 취소한 것은 이유불비·판단유탈이라며 피고 패소부분을 파기환송했다. 대법원은 임대업 제공 자산 양도의 과세 여부를 다시 판단하도록 했다. -/
def «89누7351-2» : Facts := { date := 19861205, cause := some .sale, business := some true, consideration := some true }

/-- 90누3157-1 (선고 19900810). 재화의 인도·양도는 소비세의 성격상 궁극적으로 사용·소비할 권한의 이전이 수반되어야 하므로 임가공계약에 따른 원자재 제공은 재화의 공급이 아니고, 임가공업자가 보관 중 임의로 소비했다고 성질이 변하지 않는다며 부과처분을 취소한 원심을 지지했다. -/
def «90누3157-1» : Facts := { date := 19900810, cause := some .other, business := some true, consideration := some false }

/-- 90누1960-1 (선고 19910115). 사업폐지 시 잔존재화는 제6조 제4항에 의해 사업자에게 공급된 것으로 보아야 하고, 그 후의 경락은 사업자 지위 상실 이후의 일이라 사업상 공급이 아니며, 경매절차가 폐업 전 개시되었거나 경락대금이 세액을 초과해도 결론이 같다는 원심 판단을 지지했다. 다만 공시송달 쟁점에서 원심을 파기했다. 매입세액 공제 여부는 판결문에 나타나지 않는다. -/
def «90누1960-1» : Facts := { date := 19821231, cause := some .closureRemaining, business := some false }

/-- 90누7104-1 (선고 19910312). 양도행위에 계속성·반복성이 없고 시행규칙 제1조 제1항의 부동산매매업 요건에 해당하지 않아 원고를 부동산매매업자로 볼 수 없으므로 부과처분이 위법하다는 원심을 지지했다. (부동산임대업자로서 임대업 제공 자산 양도 여부는 쟁점으로 다루어지지 않았다.) -/
def «90누7104-1» : Facts := { date := 19870713, cause := some .sale, business := some false, consideration := some true }

/-- 90누7104-2 (선고 19910312). 원고는 점포양도 후에도 나머지 점포로 부동산임대업을 계속하는 사업자이고 양도 점포에 관하여 최종소비자 지위에 있지 않으므로 폐업 시 잔존재화의 자가공급으로 의제할 수 없다고 보았다. -/
def «90누7104-2» : Facts := { date := 19870713, cause := some .closureRemaining, business := some true }

/-- 90누7272-1 (선고 19910426). 항만시설은 산업기지개발촉진법상 국가에 원시귀속되어 재화의 공급이 아니라는 원심 판단을 전제로, 이를 원고 사업과 관련·부수한 용역의 공급으로 본 원심을 지지했다. 국유재산법상 기부채납 절차를 밟았다고 거래의 실질이 재화의 공급이나 무상공급으로 바뀌지 않는다. 과세는 용역의 공급으로서 유지되었다. -/
def «90누7272-1» : Facts := { date := 19860130, cause := some .other, business := some true, consideration := some true }

/-- 91누6221-1 (선고 19920728). 사업자가 사업에 제공되던 건물을 양도한 것은 영리목적이나 계속·반복성과 관계없이 과세대상 재화의 공급이라며, 과세근거가 없다고 한 원심을 법리오해로 파기했다. 다만 사업양도(제6조 제6항) 해당 여부와 폐업 후 양도로 감가상각자산 시가 0 규정이 적용되는지는 환송심에서 심리하도록 했다. -/
def «91누6221-1» : Facts := { date := 19890414, cause := some .sale, business := some true, consideration := some true }

/-- 91누6221-2 (선고 19920728). 건물의 공급은 늦어도 1989.4.15.까지 끝났고 그때 비로소 사업을 폐지했으므로 공급시기를 폐업 후로 볼 여지가 없어 폐업 시 잔존재화 자가공급으로 의제할 수 없다는 원심 결론은 수긍했다. 폐업 전후 중간지급조건부 공급에는 제6조 제4항이 적용될 여지가 없다. -/
def «91누6221-2» : Facts := { date := 19890414, cause := some .closureRemaining, business := some true }

/-- 93누524-1 (선고 19930427). 원고는 다수 부동산을 취득·신축·양도하고 1과세기간 중 1회 이상 취득·2회 이상 양도했으며 처분 시까지 일시적으로만 임대했으므로 부동산매매업자의 사업활동에 해당하고, 임대업이 인적·물적 시설의 유기적 결합체로서 독립성을 갖춘 사업이라 인정할 수 없어 사업의 양도가 아니라는 원심을 지지했다. -/
def «93누524-1» : Facts := { date := 19900831, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 94누8617-1 (선고 19941021). 부동산매매업 해당 여부는 수익목적과 매매의 규모·횟수·태양 등에 비춘 계속성·반복성을 고려해 사회통념에 따라 판단하고 시행규칙 제1조 제1항은 예시규정이라며, 원고의 수차례 매매를 부동산매매업으로 본 원심을 지지했다. -/
def «94누8617-1» : Facts := { date := 19941021, cause := some .sale, business := some true, consideration := some true }

/-- 94누8617-2 (선고 19941021). 건물 신축 후 임대업 사업자등록을 하고 일시 임대하다 양도했더라도 부동산매매업자의 사업활동의 일환이라면 과세대상이고 제6조 제6항의 사업의 양도가 아니라는 원심을 지지했다. -/
def «94누8617-2» : Facts := { date := 19941021, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 95누92-1 (선고 19951107). 원고가 전국에서 92회 취득·67회 양도하는 등 수익목적의 계속적·반복적 사업활동으로 부동산을 거래했으므로 부동산매매업에 해당한다는 원심을 지지했다. 시행규칙상 판매횟수에 미달하는 과세기간의 거래도 사업성이 부정되지 않는다. -/
def «95누92-1» : Facts := { date := 19951107, cause := some .sale, business := some true, consideration := some true }

/-- 95누92-5 (선고 19951107). 형식상 임대업 등록을 하고 일시 임대 후 양도했더라도 부동산매매업자로서의 사업활동의 일환이면 비과세 사업양도가 아니라며 제2건물을 과세대상으로 본 원심을 지지했다. -/
def «95누92-5» : Facts := { date := 19951107, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 95누12132-1 (선고 19960123). 사업자가 계약상 원인으로 재화를 공급하면 면세·비과세 규정이 없는 한 과세대상이고, 주된 사업과 관련된 우발적·일시적 공급이나 사업 청산·폐지를 위한 공급도 마찬가지라며 원고 주장을 배척한 원심을 지지했다. -/
def «95누12132-1» : Facts := { date := 19910626, cause := some .sale, business := some true, consideration := some true }

/-- 95누12132-2 (선고 19960123). 폐업을 전후하여 중간지급조건부로 재화가 공급되는 경우 공급시기에 따라 처리되므로 폐업 시 잔존재화로 취급되어 제6조 제4항이 적용될 여지가 없다고 보았다(과세는 일반 공급으로 유지). -/
def «95누12132-2» : Facts := { date := 19920529, cause := some .closureRemaining, business := some true }

/-- 94누15424-1 (선고 19960823). 경락으로 비로소 사업을 계속하지 못하게 되었을 뿐 그 전에 사업을 폐지한 바 없다면 사업자로서 사업용 부동산을 양도한 것이고, 공급 목적이 사업 유지·확장이든 청산·정리든 과세대상이라며, 과세대상이 아니고 처분이 무효라고 한 원심의 피고 패소부분을 파기했다. -/
def «94누15424-1» : Facts := { date := 19921224, cause := some .auction, business := some true, consideration := some true }

/-- 96누5063-1 (선고 19961206). 판매촉진을 위해 별도 대가 없이 공급한 칫솔진열대 비용을 판매부대비용으로 전액 손금산입했다면 그 실질적 공급대가는 칫솔 대가에 포함되어 있으므로 '주된 거래인 재화공급의 대가에 포함되지 아니한 재화의 증여'(사업상 증여)에 해당하지 않는다는 원심을 지지했다. -/
def «96누5063-1» : Facts := { date := 19961206, cause := some .selfSupply, business := some true, consideration := some true }

/-- 96누16834-1 (선고 19980123). 재화의 인도·양도는 사용·소비할 수 있도록 소유권을 이전하는 행위를 전제로 하는데, 공사비 청산 전 신축 중 건물의 소유권은 특약이 없는 한 수급인에게 있으므로 원고가 소유자로서 지분을 제3자에게 이전한 것으로 볼 수 없다며, 재화의 공급으로 본 원심의 부가가치세 부분을 파기했다. -/
def «96누16834-1» : Facts := { date := 19921204, cause := some .sale, business := some true }

/-- 97누12778-1 (선고 19980710). 사업의 양도는 인적·물적시설의 유기적 결합체를 포괄 양도하여 사업의 동일성을 유지하면서 경영주체만 교체하는 것이고 그 사실은 과세장해사유로서 납세의무자가 입증해야 하는데, 원고가 영업권 평가, 비품·종업원 승계를 주장·입증하지 못하여 목욕장사업 자체의 양도로 보기 부족하다는 원심을 지지했다. -/
def «97누12778-1» : Facts := { date := 19980710, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 97누20359-1 (선고 19990427). 조합이나 총판 소속 판매자들은 자기 명의·계산으로 판매하는 자가 아니라 제조업자를 위해 판매를 대리하고 보수를 받는 자이므로 제6조 제5항에 따라 본인인 제조업자들이 거래처에 직접 재화를 공급한 것이라는 원심을 지지했다. 원고들은 사업상 독립하여 재화를 공급하는 사업자이고 조합원으로서 이익배당만 받는다는 주장은 배척했다. -/
def «97누20359-1» : Facts := { date := 19990427, cause := some .sale, business := some true, consideration := some true }

/-- 80누565-1 (선고 19810714). 원고가 1978.1.20. 사업체 자산·부채를 포괄 양도하였으나 공장부지·건물은 그 뒤 1978.3.2. 별도 매매계약(대금 245,623,403원)으로 매도되었고 그 사이 전세계약까지 체결되었으므로 사업양도에 포함되지 않았다고 보았다. 이를 포괄적 사업양도로 본 원심을 사실오인·법리오해로 파기환송하였다. 판결문은 이를 '제6조 제4항 재화의 자가공급'에  -/
def «80누565-1» : Facts := { date := 19780302, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 83누335-1 (선고 19830927). 제1차 공급자(이상돈)가 엔진을 통관하지 않고 도피하여 수입허가가 실효되고 세관이 매각함으로써 원고는 엔진을 인도·양수받지 못하였다. 재화의 이동이 필요한 공급에서 인도가 없으면 과세요건이 충족되지 않아 세금계산서가 발행되었어도 징수 효력이 없다며 매입세액 공제를 부인한 원심을 지지하였다. -/
def «83누335-1» : Facts := { date := 19830927, cause := some .sale, consideration := some true }

/-- 83누30-1 (선고 19840124). 주택건설·부동산매매업 회사가 미분양 아파트 42세대 중 15세대를 분양 시까지 일시 임대하면서 원매자가 나타나면 분양한 사안이다. 분양을 포기하고 직접 임대한 것이 아니라 일시적·잠정적 임대에 불과하여 자가공급(시행령 제15조 제1항 제1호)에 해당하지 않는다며 부과처분을 취소한 원심을 지지하였다. -/
def «83누30-1» : Facts := { date := 19840124, cause := some .selfSupply, business := some true }

/-- 85누416-1 (선고 19850820). PVC 파이프 제조업자인 원고가 원·부자재를 빌려 제조에 소비한 뒤 타에서 구입한 동종·동량·동질의 원·부자재로 갚은 행위를 제6조 제1항, 시행령 제14조의 재화의 공급으로 본 원심을 지지하였다. -/
def «85누416-1» : Facts := { date := 19850820, cause := some .other, business := some true, consideration := some true }

/-- 85누286-1 (선고 19850924). 원단제조업체인 원고가 원사를 염색임가공업체에 맡기고 염색된 원사를 받는 과정에서 임가공업체가 다른 업체 몫 원사로 대체·충당한 거래는 단순 가공을 위한 인도·반환이어서 재화의 공급이 아니라고 보았다. 소비대차나 교환으로 보기 어렵다고 한 원심을 지지하였다. -/
def «85누286-1» : Facts := { date := 19850924, cause := some .other, business := some true }

/-- 85누476-1 (선고 19851008). 원고가 경락으로 공장건물·기계를 취득하고 사업자등록을 한 뒤 6월간 공급실적이 없자, 등록일부터 6월이 되는 1983.12.20.을 사업 미개시일로 보아 제6조 제4항 후단에 따라 잔존재화를 자기에게 공급한 것으로 본 처분이 적법하다고 하였다. 그 후 공장을 양도하였다거나 기능공을 못 구해 사업을 개시하지 못한 사정, 부동산매매업자가 아니라는 주장은 배척되 -/
def «85누476-1» : Facts := { date := 19831220, cause := some .closureRemaining, business := some true }

/-- 87누139-1 (선고 19870721). 원고가 정창순에게 은행채무 지분 1억원을 인수시키고 대지·건물 지분, 차량·집기 등 사업운영 물품·부대시설 일체를 양도하여 정창순이 공동운영한 사안이다. 사업의 동일성을 유지하면서 경영주체만 교체한 사업양도이므로 건물 지분 양도는 과세대상이 아니라는 원심을 지지하였다. -/
def «87누139-1» : Facts := { date := 19870721, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some true }

/-- 87누956-2 (선고 19880119). 원고가 사업을 소외 회사에 포괄적으로 양도하면서 미수금·미지급금만 제외한 사안이다. 시행령 제17조 제2항에서 제외되는 미수금·미지급금에는 주된 거래에 관한 것도 포함되므로 사업양도에 영향이 없다고 하여 개별자산 양도로 볼 수 없다는 원심을 지지하였다. -/
def «87누956-2» : Facts := { date := 19880119, cause := some .businessTransfer, business := some true, comprehensive := some true }

/-- 89누7283-1 (선고 19900227). 원고 회사가 해산결의·해산등기 후 임대점포 110개 중 108개를 입주상인에게 매도한 사안이다. 미분양·미임대 점포가 남아 있는 상태에서 해산결의만으로 사업이 실질적으로 폐지되었다고 볼 수 없고, 해산 전 영업활동으로서의 점포양도와 성질이 같아 과세거래라고 한 원심을 지지하였다. 시장법상 기본재산이라는 주장도 배척되었다. -/
def «89누7283-1» : Facts := { date := 19900227, cause := some .sale, business := some true, consideration := some true }

/-- 90누2376-1 (선고 19900522). 원고가 관광숙박업 사업계획 승인을 받고 증축 중이던 건물을 사업자명의와 함께 일괄 양도하고 양수 회사가 같은 상호로 관광숙박업을 경영하였다. 준비 중이던 사업의 양도로서 과세대상이 아니며, 부지·주차시설 제외도 잔존재화가 아니고 숙박업에 지장이 없다는 원심을 지지하였다. -/
def «90누2376-1» : Facts := { date := 19900522, cause := some .businessTransfer, business := some true, comprehensive := some true, transfereeTaxable := some true }

/-- 90누2383-4 (선고 19901012). 원고가 분양 목적으로 건축한 오륜빌라 4세대 중 2세대를 임대기간 중 매매에 이의 없다는 조건으로 분양 시까지 일시 임대한 사안이다. 자가공급에 해당하는 '자기 사업을 위한 직접 사용·소비'가 아니라는 원심을 지지하였다(83누30 참조). -/
def «90누2383-4» : Facts := { date := 19901012, cause := some .selfSupply, business := some true }

/-- 90누4785-1 (선고 19910222). 원고가 1978년 신축 건물로 임대업을 하다가 1987.9.2. 매매계약, 9.18. 임대업 사실상 폐지, 10.2. 잔금 수령으로 양도하였다. 양도는 임대사업자 지위의 소멸을 가져오는 정도여서 주된 사업에 관련된 우발적·일시적 공급이 아니고, 부동산매매업자로 볼 수도 없어 과세근거가 없다는 원심을 지지하였다. -/
def «90누4785-1» : Facts := { date := 19871002, cause := some .sale, business := some false, consideration := some true }

/-- 90누4785-2 (선고 19910222). 임대업 폐지 후 곧바로 건물을 양도하였으므로 제6조 제4항의 사업폐지 후 잔존재화의 자기공급으로 의제할 수 없다는 원심을 지지하였다. 매매계약은 폐지 전에 체결되어 있었다. -/
def «90누4785-2» : Facts := { date := 19870918, cause := some .closureRemaining, business := some true }

/-- 90누6873-1 (선고 19910712). 제조업체인 원고의 공장건물이 경매되어 대금이 모두 근저당권자에게 배당되고 법원이 세금계산서 교부·부가가치세 징수를 하지 않았다. 원심은 거래징수 불능을 이유로 과세할 수 없다고 하였으나, 대법원은 경매도 재화의 공급이고 사업자인 소유자가 납세의무를 지며 거래징수 여부는 무관하다고 하여 파기환송하였다. -/
def «90누6873-1» : Facts := { date := 19910712, cause := some .auction, business := some true, consideration := some true }

/-- 91누13229-2 (선고 19920814). 과세사업용으로 수입 시 부가가치세가 면제된 선박이 면세사업(미가공 참치 공급)에 일부 전용된 것으로 보아 자가공급 가액을 산입한 처분이다. 대법원은 자가공급 여부를 영 제15조 제1항 제1호의 취지에 따라 선박의 용도로 판단해야 한다며 영 제15조 제2항을 근거로 한 원심 이유를 잘못이라고 하였다. 다만 울산공장 통조림 원료로 반출된 참치 부분은 선박이 과 -/
def «91누13229-2» : Facts := { date := 19920814, cause := some .selfSupply, business := some true, inputDeducted := some false }

/-- 91누13229-3 (선고 19920814). 직접 판매 목적의 반출이 아니라 과세사업인 통조림 제조용 원료로 반출한 것이므로 반출 자체는 재화의 공급이 아니고 통조림 판매 시에 과세거래가 된다고 하여 피고 주장을 배척하였다. -/
def «91누13229-3» : Facts := { date := 19920814, cause := some .selfSupply, business := some true, consideration := some false }

/-- 93누12503-1 (선고 19931210). 원고가 민자역사 사업협약에 따라 가설역사를 건축하여 1987.11. 철도청에 기부채납하고 철도용지 점용권(1987.7.1.~2017.12.31.)을 취득한 사안이다. 점용료를 납부하더라도 점용권에는 점용료 이상의 경제적 가치가 있어 가설역사 공급도 점용권 취득과 실질적·경제적 대가관계에 있으므로 무상공급이 아니라 과세거래라고 한 원심을 지지하였다. 철거 예 -/
def «93누12503-1» : Facts := { date := 19931210, cause := some .other, business := some true, consideration := some true }

/-- 93누18396-1 (선고 19950210). 원고(한국전력공사)가 원가계산방식 도급공사에서 수급회사로 하여금 공사 중 발생한 모래를 채취·처분하게 하고 완공 후 모래대금 상당을 재료비에서 공제하였다. 사업 범위 내에서 관련·부수하여 생산한 모래를 대가를 받고 인도·양도한 것이므로 재화의 공급이라는 원심을 지지하였다. 원고가 생산요소를 직접 활용하지 않았다거나 회계규정에 따른 공제라는 사정은 영향이 없 -/
def «93누18396-1» : Facts := { date := 19950210, cause := some .sale, business := some true, consideration := some true }

/-- 95누290-1 (선고 19951110). 원고의 부동산거래 규모·횟수·태양에 비추어 이 사건 대지·여관건물 거래는 부동산매매업 영위로 인정된다는 원심을 지지하였다. 여관업을 경영하다가 양도하였더라도 부동산매매업 활동에 해당하면 과세대상이다. -/
def «95누290-1» : Facts := { date := 19951110, cause := some .sale, business := some true, consideration := some true }

/-- 95누290-2 (선고 19951110). 인적·물적 시설의 유기적 결합체로서 독립성이 인정되는 사업의 양도로 보기 부족하고, 형식상 숙박업 등록을 하고 일시 경영하다가 매도한 부동산매매업의 일환이므로 사업양도가 아니라는 원심을 지지하였다. -/
def «95누290-2» : Facts := { date := 19951110, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 94누15752-1 (선고 19960426). 원고가 국유토지 사용허가를 받아 자기 비용·책임으로 양회저장시설을 완공하여 약 3년간 사업용 고정자산으로 사용하다가 1989.8.31. 국가에 기부하였다. 원고가 소유권을 원시취득한 후 기부채납으로 국가에 이전한 재화의 공급이고 준공일의 건설용역 공급이 아니라는 원심을 지지하였다. -/
def «94누15752-1» : Facts := { date := 19890831, cause := some .other, business := some true }

/-- 95누18666-1 (선고 19961011). 원진레이온이 1993.7.10. 폐업공고, 8.3. 정리절차 폐지결정, 11.30. 파산선고를 받은 사안이다. 폐업신고가 없어도 폐업공고일에 사업을 실질적으로 폐지한 것이고, 이후 잔존재화 매도는 재고정리일 뿐 사업자 지위를 유지하는 것이 아니라는 원심을 지지하였다(이 부분 상고 배척). -/
def «95누18666-1» : Facts := { date := 19930710, cause := some .closureRemaining, business := some true }

/-- 96누12627-1 (선고 19961210). 원고들이 대여금 담보로 가등기 후 본등기를 마친 부동산을 1992.8.5. 소외 2에게 21억 7천만원에 매도하여 정산하였다. 원심은 담보권 실행 방편이어서 사업자로서의 양도가 아니라고 하였으나, 대법원은 재화의 공급은 모든 원인에 의한 인도·양도이므로 환가처분 양도도 재화의 공급이라며 파기환송하였다. 원고들의 사업자 여부는 별도로 판단하지 않았다. -/
def «96누12627-1» : Facts := { date := 19920805, cause := some .sale, consideration := some true }

/-- 96누19550-1 (선고 19980213). 원고 등이 여러 필지를 취득·분할·지목변경하고 건물을 신축하여 반복 양도한 거래의 태양·규모·횟수·보유기간에 비추어 수익 목적의 계속성·반복성이 있어 부동산매매업에 해당한다는 원심을 지지하였다. -/
def «96누19550-1» : Facts := { date := 19891111, cause := some .sale, business := some true, consideration := some true }

/-- 98두16675-1 (선고 19990209). 원고(단기금융회사)가 1992.12.4. 고려통상과 신축 중 건물을 4:6으로 공동취득하기로 약정하고 건축주를 공동명의로 변경하였다. 당시 공사대금을 기성고의 약 10%만 지급하였고 소유권 귀속 특약도 없어 소유권은 수급인에게 있었으므로 원고가 소유자로서 지분을 이전한 것이 아니어서 재화의 공급이 아니라는 원심을 지지하였다. 도급인 귀속 합의가 있었더라도  -/
def «98두16675-1» : Facts := { date := 19921204, cause := some .sale, business := some true }

/-- 97누12082-1 (선고 19990514). 원고 등 3인이 공동사업체의 권리·의무를 1/3씩 인수하는 '사업양수도계약'과 미분양 부분 분할합의를 하고 1994.12.31. 각자 명의로 이전등기한 뒤 단독 사업자등록을 하였다. 공동사업체가 3개 독립 사업단위로 구분되어 있지 않아 동일성이 유지된 양도가 아니라 해체에 불과하므로 사업양도가 아니라는 원심을 지지하였다. -/
def «97누12082-1» : Facts := { date := 19941231, cause := some .businessTransfer, business := some true, comprehensive := some false }

/-- 97누12082-2 (선고 19990514). 공유관계 해소를 위한 공유물분할 자체는 재화의 공급이 아니므로 그렇게 설시한 원심 이유는 잘못이나, 실질은 동업 해체를 위해 공유물분할의 형식을 빌려 출자지분을 현물로 반환한 것으로서 재화의 공급이므로 결론은 정당하다고 하였다. -/
def «97누12082-2» : Facts := { date := 19941231, cause := some .other, business := some true }

/-- 81누93-1 (선고 19830412). 원심은 1매당 200원이 용지의 대가가 아니라 특별회비 징수 방법에 불과하다고 사실인정하였고 대법원은 이를 수긍하였다. 대법원은 이러한 용지 무상공급과 특별회비 징수가 구 시행령(1980.12.31. 개정 전) 제14조 각호 어느 것에도 해당하지 않아 재화의 공급이 아니라고 보아, 이유설시가 미흡하나 결론이 정당하다며 피고 상고를 기각하였다. -/
def «81누93-1» : Facts := { date := 19830412, cause := some .other, consideration := some false }

/-- 84누377-1 (선고 19841226). 대법원은 차액 2㎥는 실질적으로 증여한 것이어서 구 법 제6조 제3항, 시행령 제16조 제2항에 따라 재화의 공급으로 보아 과세대상이 된다고 하여 원고의 상고를 배척하였다. 원고의 실제 반입량 초과기재 주장도 증명이 없다고 보았다. -/
def «84누377-1» : Facts := { date := 19841226, cause := some .selfSupply, business := some true, consideration := some false }

/-- 86누286-1 (선고 19860708). 원심은 광고선전용 재화의 무상배포는 재화의 공급으로 볼 수 없어 과세대상이 아니고, 이를 매출누락으로 보아 익금산입한 처분도 위법하다고 판단하였으며 대법원은 이를 지지하였다. 원고가 해당 제품을 무상공급받았다는 점이 인정되었다. -/
def «86누286-1» : Facts := { date := 19860708, cause := some .selfSupply, business := some true, consideration := some false }

/-- 86누422-1 (선고 19870210). 원심은 준공취득 전에 면세사업용으로 확정한 이상 과세사업용으로 취득했다가 면세사업에 전용한 것이 아니어서 자가공급이 아니고, 원고가 면적비율에 따라 매입세액을 재계산해 신고납부했으므로 세액 누탈도 없다고 판단하였다. 대법원은 이를 지지하였다. 원고는 예정면적비율에 따라 매입세액을 공제받아 오다가 확정신고 시 재계산하였다. -/
def «86누422-1» : Facts := { date := 19870210, cause := some .selfSupply, business := some true, consideration := some false, inputDeducted := some false }

/-- 87누694-1 (선고 19880322). 피고는 실질이 제조업자의 수출을 원고가 대행한 것이라 보아 원자재 제공을 재화 공급으로 과세하였다. 원심은 원고가 자신의 계산과 위험부담으로 수출한 직수출이고 제조업자와의 계약은 수출품 임가공계약이라 보았고, 대법원은 이를 지지하며 임가공을 위한 원자재 제공은 재화의 공급이 아니라고 하였다. -/
def «87누694-1» : Facts := { date := 19880322, cause := some .other, business := some true }

/-- 88누3581-1 (선고 19890411). 원심은 사업양도 요건을 갖춘 포괄적 승계를 인정할 증거가 없다며 원고의 사업양도 주장을 배척하였고 대법원은 이를 수긍하였다. -/
def «88누3581-1» : Facts := { date := 19890411, cause := some .businessTransfer, comprehensive := some false }

/-- 89누4574-1 (선고 19900724). 원고 회사가 사업자등록을 하고 건물을 임대하다가 임차은행에 대금 633,000,000원에 양도하고 이전등기를 마쳐준 것은 재화의 공급에 해당한다는 원심 결론을 지지하였다. -/
def «89누4574-1» : Facts := { date := 19850215, cause := some .sale, business := some true, consideration := some true }

/-- 89누4574-2 (선고 19900724). 양수은행이 다른 임차인에 대한 임대인 지위를 승계했다는 사실만으로는 부동산임대업에 관한 모든 권리와 의무를 포괄적으로 승계시키는 사업양도라 할 수 없다는 원심을 지지하였다. -/
def «89누4574-2» : Facts := { date := 19850215, cause := some .businessTransfer, business := some true, consideration := some true, comprehensive := some false }

/-- 90누6972-2 (선고 19910312). 놀이동산시설은 도시계획사업시행자인 원고가 설치한 공공시설로서 도시계획법 제83조 제2항에 따라 준공과 동시에 서울시에 원시적으로 귀속되므로 원고가 재화를 공급한 것이 아니라 용역을 공급한 것이다. 원심이 재화의 공급으로 본 것은 잘못이나 결론에 영향이 없다고 하였다. 재화의 공급은 아니지만 용역의 공급으로 과세된다. -/
def «90누6972-2» : Facts := { date := 19910312, cause := some .other, business := some true, consideration := some true }

/-- 90누9476-1 (선고 19910409). 원고는 건물신축으로 진 부채와 임대 중인 건물에 관한 계약관계 일체를 소외인이 승계하기로 하는 사업양도계약을 체결하고 이전등기를 마쳤다. 원심과 대법원은 피고가 이를 단순 자산양도(재화의 공급)로 오인한 것이 중대한 하자라고 보아 실질적으로 사업양도임을 전제하였으나, 처분이 당연무효는 아니라는 이유로 원고의 상고를 기각하였다. -/
def «90누9476-1» : Facts := { date := 19880117, cause := some .businessTransfer, business := some true, comprehensive := some true }

/-- 91누13014-1 (선고 19920526). 원고는 호텔 건물·부지·비품 일체를 양수하고 공과금·조세·차입금채무를 인수했으며 숙박업허가 명의를 변경하여 같은 상호로 경영하였다. 대법원은 외상매출금·외상매입금이 제외되거나 종업원이 인수되지 않았더라도 사업의 양도에 해당한다는 원심을 지지하며 양수인인 원고의 상고를 기각하였다. -/
def «91누13014-1» : Facts := { date := 19920526, cause := some .businessTransfer, comprehensive := some true }

/-- 92누8323-1 (선고 19921013). 원심은 건물 양도가 일시적·우발적 공급이 아니고 폐업 후 잔존재화 자가공급으로 의제할 수도 없어 과세대상이 아니라고 하였다. 대법원은 사업자가 사업폐지 목적으로 계약상 원인에 의해 재화를 공급한 이상 그 목적이 청산·정리이든 과세대상이라 하여 원심을 파기환송하였다. 판결문에 신축일과 매도일이 모두 1990.2.15.로 적혀 있어 날짜가 불명확하므로 even -/
def «92누8323-1» : Facts := { date := 19921013, cause := some .sale, business := some true, consideration := some true }

/-- 93누14134-1 (선고 19940322). 시식용 상품의 구입·배포 비용은 광고선전비에 해당하고 그 무상배포의 실질적 대가는 유상판매되는 동종상품의 대가에 포함되어 있으므로, 구 시행령 제16조 제2항의 주된 거래인 재화공급의 대가에 포함되지 않는 재화의 공급이 아니라는 원심을 지지하였다. -/
def «93누14134-1» : Facts := { date := 19940322, cause := some .selfSupply, business := some true, consideration := some false }

/-- 94누149-3 (선고 19950630). 정리회사가 과세사업과 관련해 매입한 원자재로 생산한 알루미늄 창틀을 면세사업인 국민주택건설 용역에 사용한 것은 구 법 제6조 제2항, 시행령 제15조 제1항 제1호에 따라 재화의 공급으로 본다. 자가공급으로 과세되는 이상 공통매입세액 안분에 관한 시행령 제61조는 적용되지 않는다며 원고 상고를 배척하였다. -/
def «94누149-3» : Facts := { date := 19950630, cause := some .selfSupply, business := some true, consideration := some false, inputDeducted := some true }

/-- 95누8225-1 (선고 19951013). 원고는 건물 일부를 임대하다가 1991.10.14. 건물·대지를 38억원에 매도하고 계약금·중도금을 받아 이전등기를 한 뒤 폐업신고를 하였다. 대법원은 그 목적이 사업폐지에 있더라도 사업자가 계약상 원인으로 재화를 공급한 것이므로 과세대상이라는 원심을 지지하였다. -/
def «95누8225-1» : Facts := { date := 19911014, cause := some .sale, business := some true, consideration := some true }

/-- 96누3371-2 (선고 19960611). 원심 인정처럼 감리·감독 업무만 맡았더라도 원고가 자재를 직접 구입해 공사를 시행하고 그 비용을 지급받은 부분은 실질적 이익 유무와 관계없이 재화의 공급에 해당하고, 감리·감독 용역에 필수적으로 부수하는 재화로 볼 사정도 없다. 이를 과세대상이 아니라고 본 원심은 법리오해라 하여 파기환송하였다. -/
def «96누3371-2» : Facts := { date := 19960611, cause := some .sale, consideration := some true }

/-- 97누3224-1 (선고 19980327). 원고는 골재채취장 임야·건물·기계장치 등 일체를 현물출자해 법인을 설립하고 종업원 17명과 허가명의도 법인에 넘겼으며, 법인은 같은 사업장에서 같은 사업을 하였다. 현물출자액의 8%에 불과한 쇄석 재고를 대출금 상환 정리를 위해 제외하고 1년간 판매한 사정은 사업양도에 장애가 되지 않는다는 원심을 지지하여 피고 상고를 기각하였다. 형식은 현물출자이다. -/
def «97누3224-1» : Facts := { date := 19980327, cause := some .businessTransfer, business := some true, comprehensive := some true }

/-- 97누6100-1 (선고 19990413). 원심은 조합원들이 건축자금 제공자로서 점포를 원시취득했으므로 조합으로부터 공급받은 것이 아니라고 보았다. 대법원은 조합이 공동 사업자등록을 하고 독립한 계산으로 상가를 신축해 조합 명의로 점포를 임대하는 등 사업자로 활동하다가 점포를 조합원들에게 분양하고 부가가치세를 거래징수했으므로, 조합은 사업자이고 그 분양은 재화의 공급이라 하여 원심을 파기환송하였다. -/
def «97누6100-1» : Facts := { date := 19950504, cause := some .other, business := some true }

theorem «82누86-1_ok» : calibrated «82누86-1» = supply := by decide
theorem «82누86-2_fail» : calibrated «82누86-2» ≠ undetermined := by decide
theorem «83누104-1_ok» : calibrated «83누104-1» = notSupply := by decide
theorem «83누683-1_ok» : calibrated «83누683-1» = supply := by decide
theorem «84누279-1_ok» : calibrated «84누279-1» = supply := by decide
theorem «84누330-1_ok» : calibrated «84누330-1» = supply := by decide
theorem «84누640-1_ok» : calibrated «84누640-1» = notSupply := by decide
theorem «85누517-1_ok» : calibrated «85누517-1» = supply := by decide
theorem «85누763-1_ok» : calibrated «85누763-1» = supply := by decide
theorem «85누586-1_fail» : calibrated «85누586-1» ≠ notSupply := by decide
theorem «86누4-1_fail» : calibrated «86누4-1» ≠ supply := by decide
theorem «88누7231-1_ok» : calibrated «88누7231-1» = notSupply := by decide
theorem «89누7351-2_fail» : calibrated «89누7351-2» ≠ undetermined := by decide
theorem «90누3157-1_ok» : calibrated «90누3157-1» = notSupply := by decide
theorem «90누1960-1_ok» : calibrated «90누1960-1» = supply := by decide
theorem «90누7104-1_ok» : calibrated «90누7104-1» = notSupply := by decide
theorem «90누7104-2_fail» : calibrated «90누7104-2» ≠ notSupply := by decide
theorem «90누7272-1_fail» : calibrated «90누7272-1» ≠ notSupply := by decide
theorem «91누6221-1_ok» : calibrated «91누6221-1» = supply := by decide
theorem «91누6221-2_fail» : calibrated «91누6221-2» ≠ notSupply := by decide
theorem «93누524-1_ok» : calibrated «93누524-1» = supply := by decide
theorem «94누8617-1_ok» : calibrated «94누8617-1» = supply := by decide
theorem «94누8617-2_ok» : calibrated «94누8617-2» = supply := by decide
theorem «95누92-1_ok» : calibrated «95누92-1» = supply := by decide
theorem «95누92-5_ok» : calibrated «95누92-5» = supply := by decide
theorem «95누12132-1_ok» : calibrated «95누12132-1» = supply := by decide
theorem «95누12132-2_fail» : calibrated «95누12132-2» ≠ notSupply := by decide
theorem «94누15424-1_ok» : calibrated «94누15424-1» = supply := by decide
theorem «96누5063-1_ok» : calibrated «96누5063-1» = notSupply := by decide
theorem «96누16834-1_fail» : calibrated «96누16834-1» ≠ notSupply := by decide
theorem «97누12778-1_ok» : calibrated «97누12778-1» = supply := by decide
theorem «97누20359-1_ok» : calibrated «97누20359-1» = supply := by decide
theorem «80누565-1_ok» : calibrated «80누565-1» = supply := by decide
theorem «83누335-1_fail» : calibrated «83누335-1» ≠ notSupply := by decide
theorem «83누30-1_ok» : calibrated «83누30-1» = notSupply := by decide
theorem «85누416-1_ok» : calibrated «85누416-1» = supply := by decide
theorem «85누286-1_fail» : calibrated «85누286-1» ≠ notSupply := by decide
theorem «85누476-1_ok» : calibrated «85누476-1» = supply := by decide
theorem «87누139-1_ok» : calibrated «87누139-1» = notSupply := by decide
theorem «87누956-2_ok» : calibrated «87누956-2» = notSupply := by decide
theorem «89누7283-1_ok» : calibrated «89누7283-1» = supply := by decide
theorem «90누2376-1_ok» : calibrated «90누2376-1» = notSupply := by decide
theorem «90누2383-4_ok» : calibrated «90누2383-4» = notSupply := by decide
theorem «90누4785-1_ok» : calibrated «90누4785-1» = notSupply := by decide
theorem «90누4785-2_fail» : calibrated «90누4785-2» ≠ notSupply := by decide
theorem «90누6873-1_ok» : calibrated «90누6873-1» = supply := by decide
theorem «91누13229-2_ok» : calibrated «91누13229-2» = notSupply := by decide
theorem «91누13229-3_ok» : calibrated «91누13229-3» = notSupply := by decide
theorem «93누12503-1_ok» : calibrated «93누12503-1» = supply := by decide
theorem «93누18396-1_ok» : calibrated «93누18396-1» = supply := by decide
theorem «95누290-1_ok» : calibrated «95누290-1» = supply := by decide
theorem «95누290-2_ok» : calibrated «95누290-2» = supply := by decide
theorem «94누15752-1_ok» : calibrated «94누15752-1» = supply := by decide
theorem «95누18666-1_ok» : calibrated «95누18666-1» = supply := by decide
theorem «96누12627-1_ok» : calibrated «96누12627-1» = supply := by decide
theorem «96누19550-1_ok» : calibrated «96누19550-1» = supply := by decide
theorem «98두16675-1_fail» : calibrated «98두16675-1» ≠ notSupply := by decide
theorem «97누12082-1_ok» : calibrated «97누12082-1» = supply := by decide
theorem «97누12082-2_ok» : calibrated «97누12082-2» = supply := by decide
theorem «81누93-1_ok» : calibrated «81누93-1» = notSupply := by decide
theorem «84누377-1_fail» : calibrated «84누377-1» ≠ supply := by decide
theorem «86누286-1_ok» : calibrated «86누286-1» = notSupply := by decide
theorem «86누422-1_ok» : calibrated «86누422-1» = notSupply := by decide
theorem «87누694-1_fail» : calibrated «87누694-1» ≠ notSupply := by decide
theorem «88누3581-1_ok» : calibrated «88누3581-1» = supply := by decide
theorem «89누4574-1_ok» : calibrated «89누4574-1» = supply := by decide
theorem «89누4574-2_ok» : calibrated «89누4574-2» = supply := by decide
theorem «90누6972-2_fail» : calibrated «90누6972-2» ≠ notSupply := by decide
theorem «90누9476-1_ok» : calibrated «90누9476-1» = notSupply := by decide
theorem «91누13014-1_ok» : calibrated «91누13014-1» = notSupply := by decide
theorem «92누8323-1_ok» : calibrated «92누8323-1» = supply := by decide
theorem «93누14134-1_ok» : calibrated «93누14134-1» = notSupply := by decide
theorem «94누149-3_ok» : calibrated «94누149-3» = supply := by decide
theorem «95누8225-1_ok» : calibrated «95누8225-1» = supply := by decide
theorem «96누3371-2_ok» : calibrated «96누3371-2» = supply := by decide
theorem «97누3224-1_ok» : calibrated «97누3224-1» = notSupply := by decide
theorem «97누6100-1_ok» : calibrated «97누6100-1» = supply := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «82누86-1_literal» : literal «82누86-1» = supply := by decide
theorem «82누86-2_literal_fails» : literal «82누86-2» ≠ undetermined := by decide
theorem «83누104-1_literal» : literal «83누104-1» = notSupply := by decide
theorem «83누683-1_literal» : literal «83누683-1» = supply := by decide
theorem «84누279-1_literal» : literal «84누279-1» = supply := by decide
theorem «84누330-1_literal» : literal «84누330-1» = supply := by decide
theorem «84누640-1_literal» : literal «84누640-1» = notSupply := by decide
theorem «85누517-1_literal» : literal «85누517-1» = supply := by decide
theorem «85누763-1_literal» : literal «85누763-1» = supply := by decide
theorem «85누586-1_literal_fails» : literal «85누586-1» ≠ notSupply := by decide
theorem «86누4-1_literal_fails» : literal «86누4-1» ≠ supply := by decide
theorem «88누7231-1_literal» : literal «88누7231-1» = notSupply := by decide
theorem «89누7351-2_literal_fails» : literal «89누7351-2» ≠ undetermined := by decide
theorem «90누3157-1_literal» : literal «90누3157-1» = notSupply := by decide
theorem «90누1960-1_literal» : literal «90누1960-1» = supply := by decide
theorem «90누7104-1_literal» : literal «90누7104-1» = notSupply := by decide
theorem «90누7104-2_literal_fails» : literal «90누7104-2» ≠ notSupply := by decide
theorem «90누7272-1_literal_fails» : literal «90누7272-1» ≠ notSupply := by decide
theorem «91누6221-1_literal» : literal «91누6221-1» = supply := by decide
theorem «91누6221-2_literal_fails» : literal «91누6221-2» ≠ notSupply := by decide
theorem «93누524-1_literal» : literal «93누524-1» = supply := by decide
theorem «94누8617-1_literal» : literal «94누8617-1» = supply := by decide
theorem «94누8617-2_literal» : literal «94누8617-2» = supply := by decide
theorem «95누92-1_literal» : literal «95누92-1» = supply := by decide
theorem «95누92-5_literal» : literal «95누92-5» = supply := by decide
theorem «95누12132-1_literal» : literal «95누12132-1» = supply := by decide
theorem «95누12132-2_literal_fails» : literal «95누12132-2» ≠ notSupply := by decide
theorem «94누15424-1_literal» : literal «94누15424-1» = supply := by decide
theorem «96누5063-1_literal_fails» : literal «96누5063-1» ≠ notSupply := by decide
theorem «96누16834-1_literal_fails» : literal «96누16834-1» ≠ notSupply := by decide
theorem «97누12778-1_literal» : literal «97누12778-1» = supply := by decide
theorem «97누20359-1_literal» : literal «97누20359-1» = supply := by decide
theorem «80누565-1_literal» : literal «80누565-1» = supply := by decide
theorem «83누335-1_literal_fails» : literal «83누335-1» ≠ notSupply := by decide
theorem «83누30-1_literal_fails» : literal «83누30-1» ≠ notSupply := by decide
theorem «85누416-1_literal» : literal «85누416-1» = supply := by decide
theorem «85누286-1_literal_fails» : literal «85누286-1» ≠ notSupply := by decide
theorem «85누476-1_literal» : literal «85누476-1» = supply := by decide
theorem «87누139-1_literal» : literal «87누139-1» = notSupply := by decide
theorem «87누956-2_literal» : literal «87누956-2» = notSupply := by decide
theorem «89누7283-1_literal» : literal «89누7283-1» = supply := by decide
theorem «90누2376-1_literal» : literal «90누2376-1» = notSupply := by decide
theorem «90누2383-4_literal_fails» : literal «90누2383-4» ≠ notSupply := by decide
theorem «90누4785-1_literal» : literal «90누4785-1» = notSupply := by decide
theorem «90누4785-2_literal_fails» : literal «90누4785-2» ≠ notSupply := by decide
theorem «90누6873-1_literal» : literal «90누6873-1» = supply := by decide
theorem «91누13229-2_literal» : literal «91누13229-2» = notSupply := by decide
theorem «91누13229-3_literal_fails» : literal «91누13229-3» ≠ notSupply := by decide
theorem «93누12503-1_literal» : literal «93누12503-1» = supply := by decide
theorem «93누18396-1_literal» : literal «93누18396-1» = supply := by decide
theorem «95누290-1_literal» : literal «95누290-1» = supply := by decide
theorem «95누290-2_literal» : literal «95누290-2» = supply := by decide
theorem «94누15752-1_literal» : literal «94누15752-1» = supply := by decide
theorem «95누18666-1_literal» : literal «95누18666-1» = supply := by decide
theorem «96누12627-1_literal» : literal «96누12627-1» = supply := by decide
theorem «96누19550-1_literal» : literal «96누19550-1» = supply := by decide
theorem «98두16675-1_literal_fails» : literal «98두16675-1» ≠ notSupply := by decide
theorem «97누12082-1_literal» : literal «97누12082-1» = supply := by decide
theorem «97누12082-2_literal» : literal «97누12082-2» = supply := by decide
theorem «81누93-1_literal» : literal «81누93-1» = notSupply := by decide
theorem «84누377-1_literal_fails» : literal «84누377-1» ≠ supply := by decide
theorem «86누286-1_literal_fails» : literal «86누286-1» ≠ notSupply := by decide
theorem «86누422-1_literal» : literal «86누422-1» = notSupply := by decide
theorem «87누694-1_literal_fails» : literal «87누694-1» ≠ notSupply := by decide
theorem «88누3581-1_literal» : literal «88누3581-1» = supply := by decide
theorem «89누4574-1_literal» : literal «89누4574-1» = supply := by decide
theorem «89누4574-2_literal» : literal «89누4574-2» = supply := by decide
theorem «90누6972-2_literal_fails» : literal «90누6972-2» ≠ notSupply := by decide
theorem «90누9476-1_literal» : literal «90누9476-1» = notSupply := by decide
theorem «91누13014-1_literal» : literal «91누13014-1» = notSupply := by decide
theorem «92누8323-1_literal» : literal «92누8323-1» = supply := by decide
theorem «93누14134-1_literal_fails» : literal «93누14134-1» ≠ notSupply := by decide
theorem «94누149-3_literal» : literal «94누149-3» = supply := by decide
theorem «95누8225-1_literal» : literal «95누8225-1» = supply := by decide
theorem «96누3371-2_literal» : literal «96누3371-2» = supply := by decide
theorem «97누3224-1_literal» : literal «97누3224-1» = notSupply := by decide
theorem «97누6100-1_literal» : literal «97누6100-1» = supply := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("82누86-1", «82누86-1», supply),
  ("82누86-2", «82누86-2», undetermined),
  ("83누104-1", «83누104-1», notSupply),
  ("83누683-1", «83누683-1», supply),
  ("84누279-1", «84누279-1», supply),
  ("84누330-1", «84누330-1», supply),
  ("84누640-1", «84누640-1», notSupply),
  ("85누517-1", «85누517-1», supply),
  ("85누763-1", «85누763-1», supply),
  ("85누586-1", «85누586-1», notSupply),
  ("86누4-1", «86누4-1», supply),
  ("88누7231-1", «88누7231-1», notSupply),
  ("89누7351-2", «89누7351-2», undetermined),
  ("90누3157-1", «90누3157-1», notSupply),
  ("90누1960-1", «90누1960-1», supply),
  ("90누7104-1", «90누7104-1», notSupply),
  ("90누7104-2", «90누7104-2», notSupply),
  ("90누7272-1", «90누7272-1», notSupply),
  ("91누6221-1", «91누6221-1», supply),
  ("91누6221-2", «91누6221-2», notSupply),
  ("93누524-1", «93누524-1», supply),
  ("94누8617-1", «94누8617-1», supply),
  ("94누8617-2", «94누8617-2», supply),
  ("95누92-1", «95누92-1», supply),
  ("95누92-5", «95누92-5», supply),
  ("95누12132-1", «95누12132-1», supply),
  ("95누12132-2", «95누12132-2», notSupply),
  ("94누15424-1", «94누15424-1», supply),
  ("96누5063-1", «96누5063-1», notSupply),
  ("96누16834-1", «96누16834-1», notSupply),
  ("97누12778-1", «97누12778-1», supply),
  ("97누20359-1", «97누20359-1», supply),
  ("80누565-1", «80누565-1», supply),
  ("83누335-1", «83누335-1», notSupply),
  ("83누30-1", «83누30-1», notSupply),
  ("85누416-1", «85누416-1», supply),
  ("85누286-1", «85누286-1», notSupply),
  ("85누476-1", «85누476-1», supply),
  ("87누139-1", «87누139-1», notSupply),
  ("87누956-2", «87누956-2», notSupply),
  ("89누7283-1", «89누7283-1», supply),
  ("90누2376-1", «90누2376-1», notSupply),
  ("90누2383-4", «90누2383-4», notSupply),
  ("90누4785-1", «90누4785-1», notSupply),
  ("90누4785-2", «90누4785-2», notSupply),
  ("90누6873-1", «90누6873-1», supply),
  ("91누13229-2", «91누13229-2», notSupply),
  ("91누13229-3", «91누13229-3», notSupply),
  ("93누12503-1", «93누12503-1», supply),
  ("93누18396-1", «93누18396-1», supply),
  ("95누290-1", «95누290-1», supply),
  ("95누290-2", «95누290-2», supply),
  ("94누15752-1", «94누15752-1», supply),
  ("95누18666-1", «95누18666-1», supply),
  ("96누12627-1", «96누12627-1», supply),
  ("96누19550-1", «96누19550-1», supply),
  ("98두16675-1", «98두16675-1», notSupply),
  ("97누12082-1", «97누12082-1», supply),
  ("97누12082-2", «97누12082-2», supply),
  ("81누93-1", «81누93-1», notSupply),
  ("84누377-1", «84누377-1», supply),
  ("86누286-1", «86누286-1», notSupply),
  ("86누422-1", «86누422-1», notSupply),
  ("87누694-1", «87누694-1», notSupply),
  ("88누3581-1", «88누3581-1», supply),
  ("89누4574-1", «89누4574-1», supply),
  ("89누4574-2", «89누4574-2», supply),
  ("90누6972-2", «90누6972-2», notSupply),
  ("90누9476-1", «90누9476-1», notSupply),
  ("91누13014-1", «91누13014-1», notSupply),
  ("92누8323-1", «92누8323-1», supply),
  ("93누14134-1", «93누14134-1», notSupply),
  ("94누149-3", «94누149-3», supply),
  ("95누8225-1", «95누8225-1», supply),
  ("96누3371-2", «96누3371-2», supply),
  ("97누3224-1", «97누3224-1», notSupply),
  ("97누6100-1", «97누6100-1», supply)
]

end VJK.VAT.Supply.Holdout
