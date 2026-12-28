import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2021-11-11 선고 2020다224739 (임금)

원문: precedent-kr `민사/대법원/대법원_2021-11-11_2020다224739.md` (sha256 `873645cce6b53af7…`).
문장 대장: `docs/overt56/ledger/2020다224739.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2020Da224739

namespace I1

/-!
## 쟁점 2020다224739-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s24] 원문: "이 사건 고정시간외수당이 소정근로에 대한 대가로 지급된 것이라고 보기 어렵다"

**미증명** (other): 순환: 다툼이 소정근로의 대가인지이고, 이를 부정한 구절(s24)이 곧 결론이다. ¬ forWork로 받지 않았다. 고정 연장근로의 대가라는 점은 법원이 가능성·여지로만 말했고(s28, s29), 이를 배제 사유로 삼는 규칙(NotForWork)도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "기본급의 20%’를 월 급여에 포함하여 지급한다는 취지로 규정되어 있다" -/
  f1 : w.schedule = some .periodic
  /-- [s22] 원문: "신규채용자·중도입사자·복직자는 발령일부터 근무일수에 비례하여 일할 계산하고 병가자·휴직자·퇴직자는 근무일까지 일할 계산한다는 취지의 규정이 있다" -/
  f2 : w.proRata = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    proRata := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2020Da224739
