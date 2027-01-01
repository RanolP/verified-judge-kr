import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2015-11-12 선고 2015도3107 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2015-11-12_2015도3107.md` (sha256 `24b85c9907c5ba7e…`).
문장 대장: `docs/traffic3/ledger/2015도3107.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2015Do3107

namespace I1

/-!
## 쟁점 2015도3107-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s17] 원문: "이 사건 교통사고를 교통사고처리 특례법 제3조 제2항 단서 제1호의 안전표지가 표시하는 지시위반 사고에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: junction_sign
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인은 BMW 승용차를 운전하여" -/
  f1 : w.accusedDrove = true
  /-- [s15] 원문: "이 사건 교차로 내에서 진로변경을 시도하다가 그 진행방향 우측에서 진행하던 마티즈 차량을 충격하였고" -/
  f2 : w.whileDriving = true
  /-- [s15] 원문: "피해자에게 판시와 같은 상해를 입힌 사실" -/
  f3 : w.charge = .injury
  /-- [s17] 원문: "교통사고처리 특례법 제3조 제2항 단서 제1호의 안전표지가 표시하는 지시위반 사고" -/
  f4 : w.raised = some [.clause .sign]
  /-- [s15] 원문: "진로변경을 금지하는 내용의 안전표지가 설치되지 아니한 이 사건 교차로 내에서 진로변경을 시도하다가" -/
  f5 : ∀ k, k ∈ w.disobeyedSigns → k = .beforeJunction

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f4, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  obtain ⟨k, hk, hs⟩ := hm.2.1
  have h := hf.f5 k hk
  subst h
  exact hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .sign]
    disobeyedSigns := [.beforeJunction] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2015Do3107
