import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1993-11-09 선고 93누9989 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-09_93누9989.md` (sha256 `d68682340cb560ed…`).
문장 대장: `docs/adm19/ledger/93누9989.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C93Nu9989

namespace I1

/-!
## 쟁점 93누9989-1 — hold-out(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s17] 원문: "1991. 11. 25.자 감액경정처분을 새로운 과세처분으로 보아 그 취소를 구하는 이 사건 소는 전심절차의 적법여부를 가려 볼 필요없이 소를 각하하여야 할 것이다"

**미증명** (rule_gap): 감액한 세액과 종전 납기를 적은 고지서의 재발급이 "전부 취소 후 새 부과"인지 "감액경정에 따른 징수처분"인지가 다툼인데, 이를 원자 사실에서 가르는 일반 법리가 판결문에 없다(s16은 이 사건에 대한 판단). 그 판단 하나가 곧 결론이라 전제로 받지 않는다. 감액경정은 대상이 아니라는 법리(s10)는 규칙에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "1991. 11. 25.자 감액경정처분을 새로운 과세처분으로 보아 그 취소를 구하는 이 사건 소" -/
  f1 : w.act = some (.determination .second)
  /-- [s16] 원문: "납세고지서에 감액된 취득세액과 종전과 동일한 납기를 기재하여 원고에게 재발급" -/
  f2 : w.secondForm = some .reissue
  /-- [s16] 원문: "감액된 취득세액" -/
  f3 : w.secondLowers = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Lowers w := by
  exact .stated hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondForm := some .reissue
    secondLowers := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C93Nu9989
