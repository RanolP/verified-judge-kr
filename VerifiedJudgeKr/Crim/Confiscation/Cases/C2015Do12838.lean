import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2015-10-29 선고 2015도12838 (수뢰후부정처사·뇌물수수·뇌물요구·사기·공갈(인정된죄명:사기)·알선뇌물수수)

원문: precedent-kr `형사/대법원/대법원_2015-10-29_2015도12838.md` (sha256 `9ffa963a4d1aea5a…`).
문장 대장: `docs/confisc48/ledger/2015도12838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2015Do12838

namespace I1

/-!
## 쟁점 2015도12838-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s18] 원문: "그 가액을 추징할 수도 없는 것임에도"

**미증명** (vocab_gap): 법원이 든 사실은 "돈을 빌려달라고 요구하였으나 상대방이 즉각 거부했다"는 것이다(s18). Link에는 요구에 그친 경우가 없다(bribeOffered는 약속·공여 의사표시에 그친 경우다). 금품이 특정되지 않았다는 말(specified = some false)은 이 쟁점에서 법원이 내린 판단이어서 받으면 순환이다. 요구가 거부되었다는 사실에서 특정되지 않았음을 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "형법 제134조가 규정한 추징" -/
  f1 : w.basis = .bribe134
  /-- [s16] 원문: "공소외 1에게 요구한 500만 원과 공소외 2에게 요구한 2,300만 원 부분이 모두 유죄로 인정된다고 하여" -/
  f2 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2015Do12838
