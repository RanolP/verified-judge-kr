import VerifiedJudgeKr.CIT.Donation

/-!
# 접대비·기부금 손금불산입 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/cit25/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Donation.Validation

open Verdict

/-- 2017두63887-1 (선고 20180315). 파기환송. 대법원은 이 사건 기부행위가 기부금품법 규정에 따라 공익적 목적으로 상대방 및 수혜자를 태백시로 하여 이루어진 것으로 조세회피 목적이 있었다고 보기 어려워 손금산입이 허용되는 법정기부금에 해당하고, 기부행위와 태백시의 자금지원행위를 하나의 거래로 단정해 과세할 수 없다고 하였다. 부당행위계산부인 대상이라는 전제에서 처분이 적법하다고 본 원심에는  -/
def «2017두63887-1» : Facts := { date := 20121231, fyStart := some 20120101, claim := some .notDonation, gratuitous := some true, recipient := some .outsider, donee := some .statutory, mode := some .gift, disallowed := some 15000000000 }

/-- 2018두37472-2 (선고 20191227). 원고(의료법인)의 상고 기각. 원고는 기준 소득금액을 법정기부금·지정기부금뿐 아니라 고유목적사업준비금도 손금에 산입하기 전의 소득금액으로 보아 신고하였다. 대법원은 '해당 사업연도의 소득금액'은 법정기부금과 지정기부금만을 손금에 산입하기 전의 소득금액을 의미하고 고유목적사업준비금까지 손금산입하기 전의 금액으로 해석할 수 없다고 본 원심을 수긍하였다. 구체적 -/
def «2018두37472-2» : Facts := { date := 20191227, claim := some .overLimit, donee := some .statutory }

/-- 2025두34772-1 (선고 20260212). 상고기각. 원심은 이 사건 할인혜택이 원고 직원, 추천인(연예인·운동선수) 등에게도 제공되는 등 공통된 사업상 이해관계로 묶기 어려운 불특정 집단을 대상으로 판매촉진 등의 목적으로 시행되어 특정인과 친목을 두텁게 하여 거래관계의 원활한 진행을 도모하려는 접대 목적이 있었다고 단정하기 어렵고, 일방적 손실을 일으키는 소비적·출혈적 지출이 아닌 통상의 할인판매 -/
def «2025두34772-1» : Facts := { date := 20151231, fyStart := some 20150101, claim := some .entertainment, gratuitous := some false, business := some true, recipient := some .publicAtLarge, goodwill := some false }

theorem «2017두63887-1_ok» : calibrated «2017두63887-1» = unlawful := by decide
theorem «2018두37472-2_ok» : calibrated «2018두37472-2» = lawful := by decide
theorem «2025두34772-1_ok» : calibrated «2025두34772-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2017두63887-1_literal» : literal «2017두63887-1» = unlawful := by decide
theorem «2018두37472-2_literal» : literal «2018두37472-2» = lawful := by decide
theorem «2025두34772-1_literal» : literal «2025두34772-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2017두63887-1", «2017두63887-1», unlawful),
  ("2018두37472-2", «2018두37472-2», lawful),
  ("2025두34772-1", «2025두34772-1», unlawful)
]

end VJK.CIT.Donation.Validation
