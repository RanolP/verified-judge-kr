import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-12-30 선고 2015도12933 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2020-12-30_2015도12933.md` (sha256 `177b09a6df2ad616…`).
문장 대장: `docs/defamation/ledger/2015도12933.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2015Do12933

namespace I1

/-!
## 쟁점 2015도12933-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진·절차 위법 등으로 파기환송)
[s31] 원문: "원심판결에는 명예훼손죄의 공연성에 관한 법리를 오해하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다."

**미증명** (court_undetermined): 전파가능성을 더 심리하라며 파기환송했다(제29문). 유·무죄 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "공소외 2 외에 다른 사람은 없었다" -/
  f1 : w.reach = some .few

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2015Do12933
