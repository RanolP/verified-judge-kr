import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2017-09-07 선고 2017다222757 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2017-09-07_2017다222757.md` (sha256 `0930d3efd4380a44…`).
문장 대장: `docs/copyright/ledger/2017다222757.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2017Da222757

namespace I1

/-!
## 쟁점 2017다222757-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "링크를 게재하였지만" -/
  f1 : w.providedLinkOnly

theorem holding (w : World) (hf : Findings w) : NotInfringes w .link := by
  exact .noUse (.link hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedLinkOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2017Da222757
