import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-11-10 선고 95도1785 (부정수표단속법위반,사기)

원문: precedent-kr `형사/대법원/대법원_1995-11-10_95도1785.md` (sha256 `13f2a7769c8deecc…`).
문장 대장: `docs/badcheck2/ledger/95도1785.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C95Do1785

namespace I1

/-!
## 쟁점 95도1785-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원심판결에는 심리를 다하지 아니하였거나 신빙성이 없는 증거를 믿어 사실을 오인함으로써 판결에 영향을 미친 위법이 있다 할 것이고"

**미증명** (court_undetermined): 소지인은 특단의 사정이 없는 한 E라고 하면서도 소지인이 누구인지 더 조사하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부정수표단속법 제2조 제4항에 의하면" -/
  f1 : w.barInForceAtRuling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C95Do1785
