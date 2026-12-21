import VerifiedJudgeKr.VAT.Taxpayer

/-! # 부가가치세 납세의무자(사업자) 규칙의 일반 성질 -/

namespace VJK.VAT.Taxpayer

/-- 영리 목적의 유무와 사업자등록 여부는 결론에 영향이 없다. -/
theorem profit_irrelevant (f : Facts) (p : Option Bool) (c : Bool) :
    judgeWith c { f with profit := p } = judgeWith c f := rfl
theorem registered_irrelevant (f : Facts) (r : Option Bool) (c : Bool) :
    judgeWith c { f with registered := r } = judgeWith c f := rfl

/-- 계속·반복성이 인정되면 사업자, 부정되면 사업자가 아니다. -/
example : literal { date := 19930101, continuous := some true } = .lawful := by decide
example : literal { date := 19930101, continuous := some false, form := some true } = .unlawful := by decide
/-- 고용·종속되어 용역을 제공한 자는 사업자가 아니다. -/
example : literal { date := 20000101, continuous := some true, independent := some false } = .unlawful := by decide
/-- X가 사업자가 아님을 전제로 한 처분은 X가 사업자이면 위법하다. -/
example : literal { date := 20000101, premise := some false, form := some true, continuous := some true } = .unlawful := by decide
example : literal { date := 20000101, premise := some false, continuous := some false } = .lawful := by decide
/-- 요건 사실이 하나도 없으면 판단 유보. -/
example : calibrated { date := 20000101 } = .undetermined := by decide
/-- 타인의 계산으로 거래한 자(위탁매매인 등)는 그 공급의 납세의무자가 아니다. -/
example : literal { date := 20000101, actor := some .agent, continuous := some true } = .unlawful := by decide
/-- 단체가 공급한 거래의 구성원: `calibrated`는 단체가 별개의 주체이면 위법, `literal`은 유보. -/
example : calibrated { date := 19960101, actor := some .group, groupEntity := some true } = .unlawful := by decide
example : literal { date := 19960101, actor := some .group, groupEntity := some true } = .undetermined := by decide
example : calibrated { date := 19960101, actor := some .group, groupEntity := some false } = .undetermined := by decide
/-- 신탁: 2018년 전 공급분은 조문이 없어 유보. -/
example : calibrated { date := 20171231, trust := some true, trustRole := some .trustee } = .undetermined := by decide
/-- 2018~2021 공급분(구 제10조 제8항): 위탁자, 담보신탁 채무이행 처분은 수탁자. -/
example : literal { date := 20180101, trust := some true, trustRole := some .settlor } = .lawful := by decide
example : literal { date := 20211231, trust := some true, trustRole := some .trustee } = .unlawful := by decide
example : literal { date := 20190501, trust := some true, trustRole := some .trustee, securityDisposal := some true } = .lawful := by decide
/-- 2022년부터(제3조 제2항·제3항): 2022. 1. 1. 이후 설정 신탁은 수탁자, 위탁자 명의 공급·위탁자 지배 신탁은 위탁자. -/
example : literal { date := 20230301, trust := some true, trustSet := some 20220501, trustRole := some .trustee } = .lawful := by decide
example : literal { date := 20230301, trust := some true, trustSet := some 20220501, trustRole := some .trustee, settlorControl := some true } = .unlawful := by decide
example : literal { date := 20230301, trust := some true, trustSet := some 20220501, trustRole := some .settlor, settlorName := some true } = .lawful := by decide
/-- 부칙 제5조: 2022. 1. 1. 전에 설정한 신탁은 2022년 공급분도 위탁자(담보신탁 처분·지정개발자 처분은 수탁자). -/
example : literal { date := 20230301, trust := some true, trustSet := some 20210501, trustRole := some .trustee } = .unlawful := by decide
example : literal { date := 20230301, trust := some true, trustSet := some 20210501, trustRole := some .trustee, designatedDev := some true } = .lawful := by decide
/-- 지정개발자 처분은 2018~2021 공급분(구 제10조 제8항)에서는 수탁자 사유가 아니다. -/
example : literal { date := 20200301, trust := some true, trustRole := some .trustee, designatedDev := some true } = .unlawful := by decide
/-- 설정일을 모르고 두 규정의 답이 갈리면 유보, 같으면 그 답. -/
example : literal { date := 20230301, trust := some true, trustRole := some .trustee } = .undetermined := by decide
example : literal { date := 20230301, trust := some true, trustRole := some .trustee, securityDisposal := some true } = .lawful := by decide
/-- 공급일을 몰라 선고일을 적은 신탁 사안은 유보. -/
example : literal { date := 20230301, dateIsJudgment := true, trust := some true, trustRole := some .settlor } = .undetermined := by decide
/-- 부가가치세법 시행 전. -/
example : literal { date := 19770630, continuous := some true } = .undetermined := by decide

end VJK.VAT.Taxpayer
