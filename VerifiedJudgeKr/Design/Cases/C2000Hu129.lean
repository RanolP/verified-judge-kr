import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2001-05-15 선고 2000후129 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2001-05-15_2000후129.md` (sha256 `41037d13a8f4bf14…`).
문장 대장: `docs/design33/ledger/2000후129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2000Hu129

namespace I1

/-!
## 쟁점 2000후129-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "이 사건 등록의장이 인용의장과 유사하지 아니하다고 판단한 원심판결에는 의장의 유사 여부에 관한 법리를 오해하거나 심리를 다하지 아니한 위법이 있고"

**미증명** (court_undetermined): 대법원은 두 의장의 심미감이 유사하다고 보았으나(s10) 무효 여부의 결론은 내지 않고 다시 심리하라고 환송했다. 결론이 났더라도 다툰 유사 평가(similar)를 전제로 받아야 해서 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "선출원된 인용의장" -/
  f1 : ∃ f e, w.filed = some f ∧ w.earlierFiled = some e ∧ e < f

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 2
    earlierFiled := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2000Hu129
