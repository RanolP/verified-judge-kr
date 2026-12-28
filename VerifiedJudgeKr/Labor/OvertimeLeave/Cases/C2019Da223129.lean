import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-01-16 선고 2019다223129 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-01-16_2019다223129.md` (sha256 `6b8869bca75c2c87…`).
문장 대장: `docs/overt56/ledger/2019다223129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2019Da223129

namespace I1

/-!
## 쟁점 2019다223129-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s9] 원문: "정기성, 일률성, 고정성을 갖춘 통상임금에 해당한다고 판단하였다"

**미증명** (no_facts): 두 수당의 지급 시기·대상·조건을 말하는 구절이 없다. 요건을 갖추었다는 구절(s9)은 다툼에 대한 결론이어서 전제로 받으면 순환이다.
-/

end I1

namespace I2

/-!
## 쟁점 2019다223129-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s26] 원문: "적어도 ‘2012년도 환경미화원 임금지급 기준’이 마련된 이후에는 이 사건 각 수당과 명절휴가비는 고정성을 결여하게 되었다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "일정 근무일수를 충족하여야 하는 조건이 부가되었고" -/
  f1 : ∃ c, w.condDays = some c
  /-- [s21] 원문: "출근율이 50% 미만인 경우 이 사건 각 수당과 명절휴가비를 지급하지 않는 것으로 정해졌으며" -/
  f2 : w.proRata = some false
  /-- [s32] 원문: "2012. 12. 31. 마련된 ‘2012년도 환경미화원 임금지급 기준’" -/
  f3 : w.workFirst = some 20121231
  /-- [s24] 원문: "2014. 8. 28.까지 사이에 퇴직하였다" -/
  f4 : w.workLast = some 20140828
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.parallel = none

theorem holding (w : World) (hf : Findings w) : ¬ Ordinary w := by
  exact not_ordinary_of_old w ⟨⟨_, _, hf.f3, hf.f4, by decide, by decide⟩, by simp [hf.f5]⟩
    (Or.inr (Or.inl ⟨hf.f1, hf.f2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    condDays := some 1
    proRata := some false
    workFirst := some 20121231
    workLast := some 20140828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019다223129-3 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s27] 원문: "2014. 8. 28. 이전에 퇴직한 이 사건 환경미화원들에게는 적용되지 아니한다"

**미증명** (rule_gap): 조건을 못 채우면 지급하지 않는다(proRata = some false)고 하려면 출근율 50% 미만에게도 절반을 주기로 한 2014년도 기준이 이미 퇴직한 근로자에게 적용되지 않아야 한다. 단체협약의 소급 효력에 관한 법리가 규칙에 없고, 이를 말하는 구절(s27)은 다툼에 대한 결론이다. 종래 법리가 적용되는 기간이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "일정 근무일수를 충족하여야 하는 조건이 부가되었고" -/
  f1 : ∃ c, w.condDays = some c
  /-- [s23] 원문: "2014. 1. 1.부터 적용하기로 하였다" -/
  f2 : w.workFirst = some 20140101
  /-- [s24] 원문: "2014. 8. 28.까지 사이에 퇴직하였다" -/
  f3 : w.workLast = some 20140828
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.parallel = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldDoctrine w := by
  exact ⟨⟨_, _, hf.f2, hf.f3, by decide, by decide⟩, by simp [hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    condDays := some 1
    workFirst := some 20140101
    workLast := some 20140828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2019Da223129
