import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2022-01-27 선고 2017두52719 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두52719.md` (sha256 `51b2a655cd0879a8…`).
문장 대장: `docs/cit40/ledger/2017두52719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du52719

namespace I1

/-!
## 쟁점 2017두52719-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 시행령 제71조① 단서(경과 기간 안분) 규칙이 없다. 사업연도 기간도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "20년간 사용하면서 매년 토지 임대료를 지급" -/
  f1 : w.item = Item.lease
  /-- [s12] 원문: "해당 사업연도 익금에 추가로 산입하여" -/
  f2 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lease
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2017Du52719
