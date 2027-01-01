import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2000-04-11 선고 97후3241 (권리범위확인(의))

원문: precedent-kr `특허/대법원/대법원_2000-04-11_97후3241.md` (sha256 `cedd68ffafadf87b…`).
문장 대장: `docs/design33/ledger/97후3241.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C97Hu3241

namespace I1

/-!
## 쟁점 97후3241-1 — hold-out(사후 검증)

법원의 결론: 권리범위확인심판의 확인의 이익이 있다
[s9] 원문: "장래 실시하고자 하는 (가)호 의장이 이 사건 등록의장권의 권리범위에 속하는지 여부의 확인심판을 청구할 이익이 있다"

이 판결이 스스로 세운 법리로 증명함: scope_future, scope_interested
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "장래 실시하고자 하는 (가)호 의장이 이 사건 등록의장권의 권리범위에 속하는지 여부의 확인심판" -/
  f1 : w.scopeKind = some .negative
  /-- [s9] 원문: "장래 실시하고자 하는 (가)호 의장" -/
  f2 : w.plansToPractise = some true
  /-- [s9] 원문: "피심판청구인으로부터 의장권의 침해금지를 요청하는 경고장을 받은바 있으므로" -/
  f3 : w.rightAsserted = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.aliveAtDecision = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.baseEnded = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.targetUndisputed = none

theorem holding (w : World) (hf : Findings w) : ScopeInterest w := by
  exact ⟨hf.f1, Or.inl hf.f3, Or.inr hf.f2, by simp [NoScopeInterest, hf.f1, hf.f2, hf.f4, hf.f5, hf.f6]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .negative
    plansToPractise := some true
    rightAsserted := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97후3241-2 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s9] 원문: "양 의장이 유사하지 않다고 판단한 조치가 정당하다고 보여지는 이상"

**미증명** (vocab_gap): 순환: (가)호 의장과 등록의장이 유사하지 않다는 평가(¬ targetSimilar)를 받아야만 선다. 그 유사 여부가 권리범위 속부의 쟁점 자체이고, 다툼이 없었다는 말은 없다.
-/

end I2

end VJK.Design.Cases.C97Hu3241
