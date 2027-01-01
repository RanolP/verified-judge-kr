import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1990-11-13 선고 90누6903 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누6903.md` (sha256 `787171e2311a097d…`).
문장 대장: `docs/adm19/ledger/90누6903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C90Nu6903

namespace I1

/-!
## 쟁점 90누6903-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s9] 원문: "당초의 부과처분을 취소소송의 대상으로 삼아 정당한 세액을 초과하는 부분을 취소한 조처는 정당하다"

이 판결이 스스로 세운 법리로 증명함: unnotified_decrease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "당초의 부과처분을 취소소송의 대상으로 삼아" -/
  f1 : w.act = some (.determination .first)
  /-- [s9] 원문: "양도소득세 금796,993,029,원" -/
  f2 : w.first.amount = some 796993029
  /-- [s9] 원문: "양도소득세 금225,316,344원" -/
  f3 : w.second.amount = some 225316344
  /-- [s9] 원문: "아직 원고에게 위 경정결정을 통지하지 아니하였다" -/
  f4 : w.second.noticed = some false

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .originalUnnotifiedDecrease hf.f1 (.amounts 796993029 225316344 hf.f2 hf.f3 (by decide)) hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    first := { amount := some 796993029 }
    second := { amount := some 225316344, noticed := some false } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C90Nu6903
