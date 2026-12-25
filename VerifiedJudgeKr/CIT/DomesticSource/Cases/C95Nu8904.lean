import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1996-11-15 선고 95누8904 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-11-15_95누8904.md` (sha256 `e81556b49381d722…`).
문장 대장: `docs/cit93/ledger/95누8904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C95Nu8904

namespace I1

/-!
## 쟁점 95누8904-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s21] 원문: "원심판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 중개용역의 중요하고 본질적인 부분이 국내에서 이루어졌는지가 쟁점이고, 그 판단(s20)을 전제로 받으면 곧 국내원천이 된다. 서울지점의 업무 내용에서 그 판단을 끌어내는 원자 술어와 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "중개업 등을 영위하는" -/
  f1 : w.asserted = .business
  /-- [s10] 원문: "서울지점을 설치하여" -/
  f2 : w.hasKRPE = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .business
    hasKRPE := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C95Nu8904
