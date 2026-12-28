import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2021-08-19 선고 2017다56226 (임금)

원문: precedent-kr `민사/대법원/대법원_2021-08-19_2017다56226.md` (sha256 `01d1749fee8398cd…`).
문장 대장: `docs/overt56/ledger/2017다56226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2017Da56226

namespace I1

/-!
## 쟁점 2017다56226-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s16] 원문: "이 사건에서 임금인상 소급분은 근로기준법 시행령 제6조에서 정한 통상임금에 해당한다고 보아야 한다"

**미증명** (other): 순환: 소정근로의 대가인지와 고정성이 바로 다툼이었으므로 "소정근로의 가치를 평가하여 그 대가로 지급된 것"(s21), "고정성을 갖추고 있다"(s31)를 forWork·fixedInAdvance로 받지 않는다. 합의 전 퇴직자에게 지급하지 않은 사실(s15, s32)은 단체협약 효력의 결과일 뿐 지급 조건이 아니라고 했으므로(s33) employedCond·proRata로 옮기지 않았다. 지급일은 "임금협상 타결 이후의 급여 지급일"(s14)이어서 미리 정한 간격이라고 하지 않고, 합의 전 퇴직자가 빠지므로 정기성·일률성도 옮기지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2017다56226-2 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s38] 원문: "이 사건 개인연금보험료와 설ㆍ추석 선물비 및 설ㆍ추석 귀성여비는 통상임금에 해당하지 않으므로"

**미증명** (no_facts): 대법원은 "원심은 판시와 같은 이유로"라고만 하고 각 금품의 지급 대상·조건을 적지 않았다(s38, s39). 근로를 제공한 기간의 날짜도 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2017다56226-3 — 검증용(사후 검증)

법원의 결론: 휴일근로와 연장근로의 가산을 겹쳐 지급하지 않는다
[s42] 원문: "휴일근로에 따른 가산임금만이 지급될 뿐이고 연장근로에 따른 가산임금이 중복하여 지급되지 않는다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "그중 1일 8시간을 초과하지 않는 부분" -/
  f1 : ∃ m, w.dayMin = some m ∧ m ≤ 480
  /-- [s42] 원문: "근로의무일 동안 이미 법정근로시간인 40시간을 초과한 상태에서" -/
  f2 : ∃ m, w.weekWorkdayMin = some m ∧ 2400 < m

theorem holding (w : World) (hf : Findings w) : ¬ DoublePremium w := by
  obtain ⟨m, hm, hle⟩ := hf.f1
  exact not_double_of_within8 w hm hle

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 480
    weekWorkdayMin := some 2401 }

theorem consistent : Findings model := by
  exact ⟨⟨480, rfl, by decide⟩, ⟨2401, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2017다56226-4 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s46] 원문: "이 사건 정기상여금이 소정근로의 대가로서 정기성ㆍ일률성ㆍ고정성을 갖춘 통상임금에 해당한다고 판단하였다"

**미증명** (other): 순환: 정기상여금이 통상임금의 요건을 갖췄는지가 다툼이었고 판결문에는 그 결론 구절(s46)뿐이다. 지급 주기·대상·조건을 인정한 구절이 없다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C2017Da56226
