import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1985-04-09 선고 84도2194 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1985-04-09_84도2194.md` (sha256 `bd8668d64f7220fe…`).
문장 대장: `docs/traffic3/ledger/84도2194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do2194

namespace I1

/-!
## 쟁점 84도2194-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "동법 제4조에 관한 법리오해 내지 심리미진의 위법이 있다 할 것이므로"

**미증명** (court_undetermined): 대법원은 사고차량이 제4조 제2항의 보험에 가입되었는지를 원심이 심리하지 않았다고 하여 파기환송했을 뿐, 그 보험이 제4조의 보험인지(공소를 제기할 수 있는지)에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이건 차량은 사업용 차량으로서 자동차종합보험에 가입된 사실은 인정할 수 있으나" -/
  f1 : ∃ p, p ∈ w.policies ∧ p.kind = .comprehensive
  /-- [s9] 원문: "이 사건 사고차량의 운전자인 피고인" -/
  f2 : w.accusedDrove = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policies := [{ kind := .comprehensive }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do2194
