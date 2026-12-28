import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1976-01-27 선고 75다2065 (부동산가압류집행취소)

원문: precedent-kr `민사/대법원/대법원_1976-01-27_75다2065.md` (sha256 `2b5abaabb2357fa6…`).
문장 대장: `docs/prov288/ledger/75다2065.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C75Da2065

namespace I1

/-!
## 쟁점 75다2065-1 — 검증용(사후 검증)

법원의 결론: 취소를 구할 이익이 없다
[s7] 원문: "채무자는 가압류집행취소를 구할 수 없는 법리임에도 불구하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "강제경매개시결정에 의하여 본건 압류는 본압류로 이행된 것으로 인정될 수 있어" -/
  f1 : w.stage = some .merged

theorem holding (w : World) (hf : Findings w) : NoInterest w := by
  simp [NoInterest, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .merged }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C75Da2065
