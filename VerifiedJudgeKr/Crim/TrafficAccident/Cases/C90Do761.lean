import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1990-10-16 선고 90도761 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1990-10-16_90도761.md` (sha256 `dfc30df10827bd80…`).
문장 대장: `docs/traffic3/ledger/90도761.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C90Do761

namespace I1

/-!
## 쟁점 90도761-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s18] 원문: "에 관한 해석을 잘못하여 판결에 영향을 미친 위법이 있으므로"

**미증명** (no_facts): 판결문은 '손수레를 끌고 횡단보도를 건너는 사람은 보행자에 해당한다'는 법리만 말하고 파기환송했다. 피해자가 손수레를 끌고 있었다는 것은 '이 사건 공소사실과 같은 손수레'라고 공소사실로만 나오고, 법원이 인정한 사실로서 피해자가 횡단보도 위에 있었다(pedOnCrosswalk), 보행신호(pedLight), 손수레를 끌었다(pedMode)는 구절이 없다. 보행자 보호의무 위반(failedToYield), 인과관계(directCause), 죄명을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 특례법 조항 소정의 보행자라고는 할 수 없다고 판시하여 피고인에 대한이 사건 공소를 기각한 제1심판결을 그대로 유지하고 있다" -/
  f1 : w.raised = some [.clause .crosswalk]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C90Do761
