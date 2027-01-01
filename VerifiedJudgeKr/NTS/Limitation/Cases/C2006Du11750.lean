import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2008-10-23 선고 2006두11750 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-23_2006두11750.md` (sha256 `1c677ccadf02d51d…`).
원심: 서울고등법원 2006-06-16 선고 2005누24591, precedent-kr `세무/하급심/서울고등법원_2006-06-16_2005누24591.md` (sha256 `045365ef9360fd15…`).
제1심: 서울행정법원 2005-09-20 선고 2004구합34254, precedent-kr `세무/하급심/서울행정법원_2005-09-20_2004구합34254.md` (sha256 `817822bd225b9bc0…`).
문장 대장: `docs/nts26/ledger/2006두11750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2006Du11750

namespace I1

/-!
## 쟁점 2006두11750-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s16] 원문: "피고의 소외 주식회사에 대한 부과처분이 부과제척기간 7년 내인 2003. 12. 2. 이루어졌으므로 결국, 이 사건 부과처분은 적법하다고 판단하였는바, 관계 법령 및 기록에 비추어 살펴보면, 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소외 주식회사의 1996 사업연도 법인세 및 특별부가세에 대한 부과제척기간" -/
  f1 : w.tax = .corporate
  /-- [제1심 서울행정법원 2005-09-20 선고 2004구합34254 · b45] 원문: "위 과세연도에 대한 소외 회사의 법인세 및 특별부가세를 신고하지 않았다고 보는 것이 경험칙에 부합한다"
  상급심이 수긍함: [s16] "원심의 판단은 정당하고" -/
  f2 : w.filedInTime = false
  /-- [s16] 원문: "피고의 소외 주식회사에 대한 부과처분이 부과제척기간 7년 내인 2003. 12. 2. 이루어졌으므로" -/
  f3 : w.assessed = 20031202
  /-- [s23] 원문: "주된 납세의무자인 소외 주식회사에 대한 부과처분" -/
  f4 : w.liable = .taxpayer
  /-- [s23] 원문: "본세는 동액으로 하되" -/
  f5 : w.levy = .principal
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none
  /-- [제1심 서울행정법원 2005-09-20 선고 2004구합34254 · b44] 원문: "1996 사업연도에 대한 과세표준 신고기한이 도래하기 이전인 1997. 1. 16."
  상급심이 수긍함: [s16] "원심의 판단은 정당하고" -/
  f7 : 19970116 < w.filingDue
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.startShift = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  have hs : StartsOn w (nextDay w.filingDue) := .filing hf.f4 (Or.inl hf.f5) (by simp [ReturnTax, hf.f1]) hf.f8
    ⟨fun h => by simp [hf.f1] at h, fun h => by simp [hf.f1] at h⟩
  have hlo : 19970116 < nextDay w.filingDue := Nat.lt_trans hf.f7 (lt_nextDay _)
  refine within_of_seven w _ hs hf.f4 (Or.inl hf.f5) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) (Nat.le_of_lt hlo))
    (by simp [Plain, hf.f6]) ⟨hf.f2, fun h => by simp [FilingExcused, hf.f1] at h⟩ ?_
  rw [hf.f3]
  exact Nat.lt_trans (by decide : 20031202 < 19970116 + 70000) (Nat.add_lt_add_right hlo _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    filedInTime := false
    assessed := 20031202
    filingDue := 19970331 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, by decide, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두11750-2 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s20] 원문: "이 사건 부과처분은 그 부과제척기간이 경과한 후 이루어진 것이라는 원고의 주장을 배척한 것은 그 이유 설시에 다소 적절하지 아니한 점은 있지만 결론에 있어서는 정당하고"

이 판결이 스스로 세운 법리로 증명함: secondary_after_due, secondary_liability
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "과점주주로서 제2차 납세의무자인 원고에 대한 이 사건 부과처분" -/
  f1 : w.liable = .secondary
  /-- [제1심 서울행정법원 2005-09-20 선고 2004구합34254 · b15] 원문: "2003. 12. 2. 소외 회사에 대하여 법인세 및 특별부가세 합계 1,214,606,320원(법인세 715,988,940원 + 특별부가세 498,617,380원, 1차 부과처분 세액보다 늘어난 이유는 위 세액에 포함된 가산세가 증가하였기 때문이다. 이하 ‘이 사건 체납세액’이라 한다)을 부과하는 한편, 같은 날 1차 부과처분과 동일한 사유로 원고 교회를 소외 회사의 1996년 귀속 법인세의 제2차 납세의무자로 지정하여 소외 회사의 위 체납세액을 부과·고지하는 이 사건 부과처분을 하였다"
  상급심이 수긍함: [s20] "원심이 적법하게 확정한 사실에 의하면" -/
  f2 : w.assessed = 20031202
  /-- [제1심 서울행정법원 2005-09-20 선고 2004구합34254 · b15] 원문: "피고는 위 각 부과처분을 취소한 다음날인 2003. 12. 2. 소외 회사에 대하여 법인세 및 특별부가세 합계 1,214,606,320원(법인세 715,988,940원 + 특별부가세 498,617,380원, 1차 부과처분 세액보다 늘어난 이유는 위 세액에 포함된 가산세가 증가하였기 때문이다. 이하 ‘이 사건 체납세액’이라 한다)을 부과하는 한편"
  상급심이 수긍함: [s20] "원심이 적법하게 확정한 사실에 의하면" -/
  f3 : ∃ d0 d1 d2, w.mains = [⟨d0, d1, true⟩, ⟨20031202, d2, false⟩]

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨d0, d1, d2, hm⟩ := hf.f3
  have hst : standing w = some ⟨20031202, d2, false⟩ := by simp [standing, hm]
  refine ⟨_, 5, .secondary _ hf.f1 hst, .secondary hf.f1, ?_⟩
  rw [hf.f2]
  exact Nat.lt_of_lt_of_le (secondaryFrom_after w ⟨20031202, d2, false⟩).1 (Nat.le_add_right _ _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    liable := .secondary
    assessed := 20031202
    mains := [⟨20010302, 20010331, true⟩, ⟨20031202, 20031231, false⟩] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨20010302, 20010331, 20031231, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2006Du11750
