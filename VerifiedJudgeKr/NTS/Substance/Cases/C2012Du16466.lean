import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2014-07-10 선고 2012두16466 (법인(원천)세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-07-10_2012두16466.md` (sha256 `e62dbfb46457bb11…`).
문장 대장: `docs/nts14/ledger/2012두16466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2012Du16466

namespace I1

/-!
## 쟁점 2012두16466-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 네덜란드 법인이 명목회사인지가 다툼이다. "구조적으로 독립된 지주회사로서 실질귀속자"라는 원심 판단은 결론 자체이고, 설립 경위·임직원·의사결정은 "제반 사정"으로만 언급되어 옮길 구체 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "한국까르푸 전체 주식 중 79.44%" -/
  f1 : .holder ∈ w.titled
  /-- [s11] 원문: "2006. 9. 26." -/
  f2 : w.date = some 20060926

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 20060926 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2012Du16466
