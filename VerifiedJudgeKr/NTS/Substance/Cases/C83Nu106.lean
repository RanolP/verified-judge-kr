import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1984-02-14 선고 83누106 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-02-14_83누106.md` (sha256 `a182651d556de7c3…`).
문장 대장: `docs/nts14/ledger/83누106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C83Nu106

namespace I2

/-!
## 쟁점 83누106-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "원심으로서는 마땅히"

**미증명** (court_undetermined): 실지양도가액이 확정되지 않았다(원고의 주장만 있다). 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "1979년도 양도분" -/
  f1 : w.date = some 19790101

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19790101 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C83Nu106
