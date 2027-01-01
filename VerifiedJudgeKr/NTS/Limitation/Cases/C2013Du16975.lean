import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2015-07-09 선고 2013두16975 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-07-09_2013두16975.md` (sha256 `9fd965550b204a65…`).
문장 대장: `docs/nts26/ledger/2013두16975.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du16975

namespace I1

/-!
## 쟁점 2013두16975-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s12] 원문: "이 사건 처분은 국세부과의 제척기간이 도과된 후에 이루어진 과세처분으로서 무효라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: void_after_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에게 2002년 귀속 양도소득세 35,287,490원을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .income
  /-- [s8] 원문: "2002년 귀속 양도소득세 35,287,490원을 부과하는 이 사건 처분" -/
  f2 : w.levy = .principal
  /-- [s8] 원문: "원고가 2002. 8. 27. 소외인에게 이 사건 토지 등을 양도한 후" -/
  f3 : w.liable = .taxpayer
  /-- [s11] 원문: "5년이 경과한 2011. 6. 3.에 이루어졌고" -/
  f4 : w.assessed = 20110603
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.disposedOn = none
  /-- [s8] 원문: "2002년 귀속 양도소득세 35,287,490원을 부과하는 이 사건 처분" -/
  f7 : w.incomeYear = some 2002
  /-- [s8] 원문: "원고가 2002. 8. 27. 소외인에게 이 사건 토지 등을 양도한 후 2002. 11. 6. 영등포 세무서장에게" -/
  f8 : w.filer = .self
  /-- [s11] 원문: "원고가 신고한 이 사건 토지의 실지양도가액이 사실에 부합하는 것임을 알 수 있으며" -/
  f10 : w.evasion = .trueReturn
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.permitValidYear = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f13 : w.rulingFinal = none

theorem holding (w : World) (hf : Findings w) : Void w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2002 20030601 20030615 hf.f8 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2002)) := .incomeYear 2002 hf.f3 (Or.inl hf.f2) hf.f1 hf.f11 hf.f12 hf.f7 (by decide)
  have h95 : 19950101 ≤ nextDay (incomeDueOn w 2002) := Nat.le_trans (by decide) hlo
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_trueReturn w hf.f10) (not_disposedLong_of_none w hf.f6)
  refine ⟨?_, not_rulingSpecial_of_none w hf.f13⟩
  cases Classical.em (NonFiling w) with
  | inl h => exact ⟨_, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h,
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩
  | inr h => exact ⟨_, 5, hs, .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f5]) hnl h (Or.inr hf.f6),
      by rw [hf.f4]; exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20110603
    incomeYear := some 2002
    evasion := .trueReturn }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du16975
