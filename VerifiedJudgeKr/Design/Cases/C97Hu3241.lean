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

**미증명** (no_facts): 심결 때 의장권이 존속했는지를 판결문이 말하지 않아, 권리 소멸로 확인의 이익이 없는 경우를 물리칠 수 없다. 법원이 근거로 든 법리(경고를 받았거나 동종 물품을 다루는 자는 소극적 심판의 이해관계인이고, 장래 실시할 의장도 대상이 된다)는 규칙의 확인의 이익 조항에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "심판청구인으로서는 장래 실시하고자 하는 (가)호 의장이 이 사건 등록의장권의 권리범위에 속하는지 여부의 확인심판을 청구할 이익이 있다" -/
  f1 : w.scopeKind = some .negative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoScopeInterest w → w.aliveAtDecision = some false := by
  rintro ⟨_, h | ⟨h, _⟩⟩
  · exact h
  · simp [hf.f1] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .negative }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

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
