import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-10-26 선고 2015두53084 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-10-26_2015두53084.md` (sha256 `dec2a297256d3c6d…`).
문장 대장: `docs/nts14/ledger/2015두53084.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du53084

namespace I1

/-!
## 쟁점 2015두53084-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s20] 원문: "원심의 위와 같은 사실인정과 판단"

**미증명** (rule_gap): 입금액이 원고에게 실질적으로 귀속되었는지가 다툼이다. 즉시 이체·무관한 용도 사용에서 "귀속되지 않음"을 끌어내는 일반 법리가 없고(증명책임 법리는 법관의 확신 여부를 전제로 한다), 귀속 부정 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2010. 2. 18." -/
  f1 : w.date = some 20100218
  /-- [s17] 원문: "원고 명의의 계좌로 입금된 돈" -/
  f2 : .holder ∈ w.titled
  /-- [s13] 원문: "소외 2는 2010. 2. 18. 풍양운수 등의 명의로 147억 원을 대출받아" -/
  f3 : .behind ∈ w.funded

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    funded := [.behind],
    date := some 20100218 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du53084
