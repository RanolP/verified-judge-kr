import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2018-02-28 선고 2017두68585 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2017두68585.md` (sha256 `84679ed963c5cad0…`).
문장 대장: `docs/cit40/ledger/2017두68585.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du68585

namespace I1

/-!
## 쟁점 2017두68585-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 시행령 제70조①2호 단서(결산에 계상한 경과이자는 계상한 사업연도 손금)의 전용 규칙이 없다. 계상일과 사업연도 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이자는 ‘사채원금상환일에 일시 지급’" -/
  f1 : w.item = Item.interest
  /-- [s13] 원문: "인식한 경과이자를 모두 손금불산입" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interest
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2017Du68585
