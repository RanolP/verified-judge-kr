import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2000-01-21 선고 99후2198 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2000-01-21_99후2198.md` (sha256 `2463025ffba59645…`).
문장 대장: `docs/design33/ledger/99후2198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C99Hu2198

namespace I1

/-!
## 쟁점 99후2198-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "그와 관련된 특별한 사정에 대하여 더 심리해 본 다음 그 효력의 유무를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 합의가 효력이 없다는 등 특별한 사정이 있는지 더 심리하라고 파기환송해 이해관계의 유무가 정해지지 않았다. 처음에는 이해관계인이었고, 특별한 사정이 없으면 심판을 청구할 수 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 등록의장권을 침해하고 있다는 이유로 피고를 고소하여 그에 대한 수사가 진행중이던" -/
  f1 : w.rightAsserted = true
  /-- [s8] 원문: "피고는 원고 등을 상대로 한 이 사건 등록의장에 대한 등록무효심판청구를 취하하고" -/
  f2 : w.noContestPact = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Interested w ∧ (¬ w.pactException → ¬ Standing w) := by
  refine ⟨Or.inl hf.f1, ?_⟩
  intro hn hs
  rcases hs.2.2 with h | h
  · exact h hf.f2
  · exact hn h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rightAsserted := true
    noContestPact := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C99Hu2198
