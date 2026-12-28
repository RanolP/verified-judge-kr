import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2022-05-13 선고 2019다216299 (사해행위취소)

원문: precedent-kr `민사/대법원/대법원_2022-05-13_2019다216299.md` (sha256 `fa79a231a2cf56e4…`).
문장 대장: `docs/guar428/ledger/2019다216299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019Da216299

namespace I1

/-!
## 쟁점 2019다216299-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s16] 원문: "보증채무가 회생계획에서 정한 주채무의 내용과 동일하게 감축되거나 변경된다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "회생계획에서 정한 주채무의 내용" -/
  f1 : w.cut = .plan
  /-- [s18] 원문: "원고는 지역신용보증재단법의 적용을 받는 법인으로서" -/
  f2 : w.nationalFund = false

theorem holding (w : World) (hf : Findings w) : ¬ CutReaches w := by
  exact not_cutReaches_of_plan w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .plan }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019Da216299
