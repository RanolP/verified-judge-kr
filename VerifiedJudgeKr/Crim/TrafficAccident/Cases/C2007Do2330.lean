import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2007-05-31 선고 2007도2330 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-31_2007도2330.md` (sha256 `c79dd84d8aab5583…`).
문장 대장: `docs/traffic3/ledger/2007도2330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2007Do2330

namespace I1

/-!
## 쟁점 2007도2330-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s7] 원문: "피고인에 대한 판시 범죄사실을 인정할 수 있고, 그 판단에 주장과 같은 법리오해의 위법이 없다"

**미증명** (no_facts): 판결문은 '판시 범죄사실을 인정할 수 있다'고만 하고 사고 경위를 적지 않았다. 피고인 차가 중앙선을 넘었다는 사실, 부득이한 사유가 없다는 판단, 침범이 사고의 직접 원인이라는 판단, 공소사실의 죄명을 말하는 구절이 없다(s8은 피고인이 든 선례가 이 사건과 다르다는 말뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "중앙선 침범 행위를 불처벌의 예외사유로 규정하고 있는 이유" -/
  f1 : w.raised = some [.clause .centerline]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2007Do2330
