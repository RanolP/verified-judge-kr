import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2015-04-23 선고 2013다215225 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_2015-04-23_2013다215225.md` (sha256 `cc1ecc9b1da22693…`).
문장 대장: `docs/shmeet376/ledger/2013다215225.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2013Da215225

namespace I1

/-!
## 쟁점 2013다215225-1 — 검증용(사후 검증)

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s26] 원문: "근로기준법상의 근로자임을 전제로 하여 근로자퇴직급여 보장법이 규정한 퇴직금을 청구할 수는 없다"

**미증명** (rule_gap): 등기이사가 근로기준법상 근로자인지로 결론이 났다. 제388조는 이사의 보수·퇴직금이 위임사무의 대가라는 일반 법리로만 언급되었고, 정관에 따른 퇴직금 청구는 별론으로 남겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "주주총회에서 이사로 선임되어 2006. 4. 24. 피고 회사의 법인등기부에 이사로 등기되었고" -/
  f1 : w.office = some .director

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2013Da215225
