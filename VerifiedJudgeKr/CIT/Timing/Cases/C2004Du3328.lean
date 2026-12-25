import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2005-05-13 선고 2004두3328 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-13_2004두3328.md` (sha256 `3b38fae8e54ac424…`).
문장 대장: `docs/cit40/ledger/2004두3328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2004Du3328

namespace I1

/-!
## 쟁점 2004두3328-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (no_facts): 해지일과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "장기렌탈계약 및 장기할부판매계약의 중도해지에 따른 손해배상채권과 그 지연손해금채권" -/
  f1 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I5

/-!
## 쟁점 2004두3328-5 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s21] 원문: "원심의 위와 같은 인정 및 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 관행을 배척하는 결론은 기준일이 있어야 귀속으로 옮길 수 있는데 해지일·사업연도가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "장기렌탈계약 및 장기할부판매계약과 관련된 원고측 파산자의 회계처리방식" -/
  f1 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.CIT.Timing.Cases.C2004Du3328
