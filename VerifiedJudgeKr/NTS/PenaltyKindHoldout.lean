import VerifiedJudgeKr.NTS.PenaltyKind

/-!
# 가산세 종류·요건 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/nts47/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.PenaltyKind.Holdout

open Verdict

/-- 76누277-1 (선고 19770607). 원심은 국세기본법 제47조에 따라 가산세는 감면되는 국세에 당연히 포함되지 않고, 농업협동조합법 제8조는 국세기본법보다 우선하는 특별법이 아니라며 원고 주장을 배척했다. 대법원은 원심의 법률해석이 정당하다고 보아 상고를 기각했다. -/
def «76누277-1» : Facts := { date := 19770607, heavy := some false }

/-- 79누78-1 (선고 19790724). 원심은 가산세가 법인세의 일종이어서 면제된다며 부과처분을 무효로 보았다. 대법원은 국세기본법 제47조 제2항과 개정전 조세감면규제법 제2조 제2항이 농업협동조합법보다 우선 적용되므로, 이 가산세가 자료제출 의무불이행으로 부과될 수 있는 것이라면 면제 대상에서 제외된다며, 가산세의 종류를 가리지 않은 원심을 심리미진 등으로 파기환송했다. -/
def «79누78-1» : Facts := { date := 19790724, penalty := some .other, heavy := some false }

/-- 79누289-1 (선고 19801223). 조세감면규제법 제2조 제2항 시행(1975. 1. 1.) 후에는 본세인 법인세가 면제되더라도 가산세는 면제되지 않고, 법인세 면제만으로 과세표준 신고의무가 면제되지 않으므로 과소신고한 원고는 과소신고 가산세를 납부할 의무가 있다는 원심을 수긍했다. -/
def «79누289-1» : Facts := { date := 19801223, penalty := some .underReturn, heavy := some false, breached := some true }

/-- 79누289-2 (선고 19801223). 부가가치세 실시에 따른 세법조정에 관한 임시조치법 제4조로 법인세법 제66조가 삭제되어 1977. 7. 1.부터 지급보고서 제출의무가 면제되므로, 그 이후 발생분 가산세는 부과할 수 없다(그 전 발생분은 부칙 제3조에 따라 종전 예대로 부과). 원심은 1977년도 가산세 전부를 적법하다고 했으나 대법원은 이를 구분하지 않았다며 해당 부분(42,196,112 -/
def «79누289-2» : Facts := { date := 19801223, penalty := some .other, heavy := some false, breached := some false }

/-- 79누289-3 (선고 19801223). 법인세법 소정의 가산세는 법인세의 일종이므로 특별규정이 없는 한 법인세 면제 법인에 가산세만 독립하여 부과할 수 없고, 특별규정 신설 전인 1975. 5. 1. 이전에는 원고에게 법인세 가산세만 떼어 부과할 수 없다는 원심을 수긍하여 피고 상고를 기각했다. -/
def «79누289-3» : Facts := { date := 19801223, penalty := some .other, heavy := some false }

/-- 83누448-2 (선고 19840626). 원고가 자산양도차익예정신고나 과세표준확정신고를 이행하지 않은 사실이 확정되었고, 가산세 근거규정들이 헌법에 위반되지 않는다며 위헌 주장을 배척했다. 신고불성실과 납부불성실(방위세 포함) 가산세가 함께 문제되었다. -/
def «83누448-2» : Facts := { date := 19840626, penalty := some .noReturn, heavy := some false, breached := some true }

/-- 87누1034-1 (선고 19880209). 당초 신고납부와 이후 수정신고(1986. 1. 25.)는 모두 부가가치세법이 정한 정당한 절차에 따른 것이어서 세법상 의무위반이 없으므로, 추가납부액의 5/100 과소납부가산세 부과처분은 위법하다는 원심을 수긍했다. -/
def «87누1034-1» : Facts := { date := 19880209, penalty := some .latePayment, heavy := some false, breached := some false }

/-- 91누13113-1 (선고 19920428). 원고는 1990. 7. 2. 1990년 제1기분 부가가치세를 신고하고 납부세액을 납부하지 않았고, 피고가 1990. 7. 19. 납부불성실가산세를 합하여 납세고지했다. 신고로 확정된 세액을 납부할 의무를 위반한 이상 가산세 부과는 적법하고, 수정신고(1990. 8. 25.)나 경정거부(1991. 2. 5.)의 당부는 이 처분에서 다툴 수 없다고 보았다. -/
def «91누13113-1» : Facts := { date := 19920428, penalty := some .latePayment, heavy := some false, breached := some true }

/-- 91누9596-2 (선고 19920526). 원심은 원고가 철재프레임 등을 실제로 매입했다고 인정하여 그 매입을 가공거래로 본 부분은 위법하다고 보고, 지급조서미제출가산세 중 180,000원·600,000원을 초과하는 부분을 취소했다. 대법원은 실제 매입 사실인정(상고이유 제2점)을 수긍했으나, 본세 경정처분 부분의 부적법을 이유로 피고 패소부분 전체를 파기환송했다. 대법원 판단 방향상 가공거래 전제 -/
def «91누9596-2» : Facts := { date := 19920526, penalty := some .other, heavy := some false, breached := some false }

/-- 93누6744-1 (선고 19930608). 원심은 소득금액변동통지(1984. 3. 31.자) 수령을 인정할 증거가 없어 납기 전인 1984. 4. 12. 가산세를 부과한 것이 위법하다고 직권 판단했으나, 대법원은 통지가 1984. 3. 30. 발송되었고 3. 31. 수령을 엿볼 수 있는데도 송달 여부를 심리하지 않았다며 파기했다. 방향상 납기 전 부과라는 위법사유는 인정되지 않음. -/
def «93누6744-1» : Facts := { date := 19930608, penalty := some .withholding, heavy := some false }

/-- 94누12692-1 (선고 19950411). 조세감면규제법 제3조 제2항에 따라 감면되는 조세에 가산세는 포함되지 않고, 비과세가 아니라 면제일 뿐인 양도차익은 여전히 법인세법 제26조의 신고대상이므로 원고는 '신고하여야 할 과세표준에 미달하게 신고한 경우'에 해당하여 가산세 부과대상이 된다는 원심을 수긍했다. -/
def «94누12692-1» : Facts := { date := 19950411, penalty := some .underReturn, breached := some true }

/-- 95누14602-2 (선고 19970516). 본세가 감면되어도 가산세는 감면되지 않고, 구 소득세법 제121조 제1항의 '산출세액'은 감면세액 공제 전 금액이므로, 과세표준확정신고의무 해태에 대한 신고불성실가산세를 산출세액 415,873,716원의 10%인 41,587,371원으로 인정한 원심이 정당하다고 보았다. -/
def «95누14602-2» : Facts := { date := 19970516, penalty := some .noReturn, heavy := some false, breached := some true }

/-- 96누6745-2 (선고 19970613). 이 사건 가산세는 원고가 과세표준확정신고기간 내에 신고 및 자진납부의무를 이행하지 않아 부과된 것일 뿐 피고의 증액경정으로 발생한 것이 아니라는 원심을 수긍하고, 위헌·무효 주장을 배척했다. 신고불성실과 납부불성실이 함께 문제되었다. -/
def «96누6745-2» : Facts := { date := 19970613, penalty := some .noReturn, heavy := some false, breached := some true }

/-- 96누8543-1 (선고 19970613). 원심은 감면세액 300,000,000원을 공제한 금액의 10%만 신고불성실가산세라고 했으나, 대법원은 과세표준확정신고의무 해태에 대한 신고불성실가산세는 감면 전 산출세액의 10%라며 원심을 파기환송했다. 대법원 법리 방향상 산출세액 기준 가산세 부과는 적법. -/
def «96누8543-1» : Facts := { date := 19970613, penalty := some .noReturn, heavy := some false, breached := some true }

/-- 95누15704-2 (선고 19980324). 본세는 양도 전 양도인의 신고로 확정되었으나, 신고 후 미납부에 따른 납부불성실가산세는 과세관청의 별도 부과처분으로 확정되는데 그 부과·고지가 사업 양수 후에 있었으므로, 양수인인 원고에게 가산세 및 가산금에 대한 제2차 납세의무를 지울 수 없다는 원심을 수긍하여 피고 상고를 기각했다. -/
def «95누15704-2» : Facts := { date := 19980324, penalty := some .latePayment, heavy := some false }

/-- 97누16190-2 (선고 19990212). 원고가 자산양도차익 예정신고나 과세표준 확정신고를 하지 않아 피고가 신고불성실 및 납부불성실 가산세를 가산하여 1994. 4. 16. 양도소득세 34,386,090원을 부과했다. 원심은 가산세 포함 전체세액 중 실지양도차익(13,800,000원) 초과분을 전부 취소했으나, 대법원은 한도 대상은 가산세를 제외한 결정세액이라며 파기환송했다. 방향상 가산세 부분 -/
def «97누16190-2» : Facts := { date := 19990212, penalty := some .noReturn, heavy := some false, breached := some true }

theorem «76누277-1_ok» : calibrated «76누277-1» = lawful := by decide
theorem «79누78-1_fail» : calibrated «79누78-1» ≠ undetermined := by decide
theorem «79누289-1_ok» : calibrated «79누289-1» = lawful := by decide
theorem «79누289-2_ok» : calibrated «79누289-2» = unlawful := by decide
theorem «79누289-3_fail» : calibrated «79누289-3» ≠ unlawful := by decide
theorem «83누448-2_ok» : calibrated «83누448-2» = lawful := by decide
theorem «87누1034-1_ok» : calibrated «87누1034-1» = unlawful := by decide
theorem «91누13113-1_ok» : calibrated «91누13113-1» = lawful := by decide
theorem «91누9596-2_ok» : calibrated «91누9596-2» = unlawful := by decide
theorem «93누6744-1_fail» : calibrated «93누6744-1» ≠ undetermined := by decide
theorem «94누12692-1_ok» : calibrated «94누12692-1» = lawful := by decide
theorem «95누14602-2_ok» : calibrated «95누14602-2» = lawful := by decide
theorem «96누6745-2_ok» : calibrated «96누6745-2» = lawful := by decide
theorem «96누8543-1_ok» : calibrated «96누8543-1» = lawful := by decide
theorem «95누15704-2_fail» : calibrated «95누15704-2» ≠ unlawful := by decide
theorem «97누16190-2_ok» : calibrated «97누16190-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «76누277-1_literal» : literal «76누277-1» = lawful := by decide
theorem «79누78-1_literal_fails» : literal «79누78-1» ≠ undetermined := by decide
theorem «79누289-1_literal» : literal «79누289-1» = lawful := by decide
theorem «79누289-2_literal» : literal «79누289-2» = unlawful := by decide
theorem «79누289-3_literal_fails» : literal «79누289-3» ≠ unlawful := by decide
theorem «83누448-2_literal» : literal «83누448-2» = lawful := by decide
theorem «87누1034-1_literal» : literal «87누1034-1» = unlawful := by decide
theorem «91누13113-1_literal» : literal «91누13113-1» = lawful := by decide
theorem «91누9596-2_literal» : literal «91누9596-2» = unlawful := by decide
theorem «93누6744-1_literal_fails» : literal «93누6744-1» ≠ undetermined := by decide
theorem «94누12692-1_literal» : literal «94누12692-1» = lawful := by decide
theorem «95누14602-2_literal» : literal «95누14602-2» = lawful := by decide
theorem «96누6745-2_literal» : literal «96누6745-2» = lawful := by decide
theorem «96누8543-1_literal» : literal «96누8543-1» = lawful := by decide
theorem «95누15704-2_literal_fails» : literal «95누15704-2» ≠ unlawful := by decide
theorem «97누16190-2_literal» : literal «97누16190-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("76누277-1", «76누277-1», lawful),
  ("79누78-1", «79누78-1», undetermined),
  ("79누289-1", «79누289-1», lawful),
  ("79누289-2", «79누289-2», unlawful),
  ("79누289-3", «79누289-3», unlawful),
  ("83누448-2", «83누448-2», lawful),
  ("87누1034-1", «87누1034-1», unlawful),
  ("91누13113-1", «91누13113-1», lawful),
  ("91누9596-2", «91누9596-2», unlawful),
  ("93누6744-1", «93누6744-1», undetermined),
  ("94누12692-1", «94누12692-1», lawful),
  ("95누14602-2", «95누14602-2», lawful),
  ("96누6745-2", «96누6745-2», lawful),
  ("96누8543-1", «96누8543-1», lawful),
  ("95누15704-2", «95누15704-2», unlawful),
  ("97누16190-2", «97누16190-2», lawful)
]

end VJK.NTS.PenaltyKind.Holdout
