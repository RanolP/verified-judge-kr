import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1983-03-22 선고 82후70 (거절사정)

원문: precedent-kr `특허/대법원/대법원_1983-03-22_82후70.md` (sha256 `9c60ae8031cc7ecf…`).
문장 대장: `docs/design33/ledger/82후70.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C82Hu70

namespace I1

/-!
## 쟁점 82후70-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원심으로서는 위 우선권 주장의 당부에 관하여 심리판단을 한 다음, 이건 출원의장의 신규성 여부를 판단하여야 할 것이다"

**미증명** (court_undetermined): 우선권 주장의 당부를 심리하지 않았다고 보아 파기환송했다. 쉽게 창작할 수 있는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이건 의장이 1979.7.25 미합중국에 출원되었다고 우선권 주장을 하고 있음이 분명한바" -/
  f1 : w.priority = some 19790725

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priority := some 19790725 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C82Hu70
