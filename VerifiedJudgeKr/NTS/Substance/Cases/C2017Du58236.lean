import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-02-28 선고 2017두58236 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2017두58236.md` (sha256 `ebe93ef0df05d197…`).
문장 대장: `docs/nts14/ledger/2017두58236.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2017Du58236

namespace I1

/-!
## 쟁점 2017두58236-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s21] 원문: "원고들에게 상여로 귀속된 것으로 볼 수는 없고"

**미증명** (rule_gap): 주식 양도를 부인하고 분양권 양도 하나로 재구성할 수 있는지가 다툼이다. 법리는 조세회피 수단에 불과한지의 평가를 요구하고, 그 부정 판단을 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2010. 4. 7." -/
  f1 : w.date = some 20100407
  /-- [s17] 원문: "101억 5,900만 원을 수령하였다" -/
  f2 : .holder ∈ w.received
  /-- [s15] 원문: "월드디앤아이에 이 사건 분양권을 양도하였다" -/
  f3 : .third ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    received := [.holder],
    titled := [.third],
    date := some 20100407 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2017Du58236
