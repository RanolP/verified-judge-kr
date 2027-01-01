import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2020-10-29 선고 2017두51174 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-10-29_2017두51174.md` (sha256 `09ca6b31105cf25e…`).
문장 대장: `docs/ntc9/ledger/2017두51174.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2017Du51174

namespace I2

/-!
## 쟁점 2017두51174-2 — 검증용(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s35] 원문: "이 사건 각 처분 중 각 법인세 부과처분에 관한 납세고지가 위법하다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: prior_doc_cure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "그 뜻이 과세처분에 앞서 원고에게 보낸 이 사건 세무조사결과통지에 기재되어 있으므로" -/
  f1 : .priorDoc .auditResult [.auditorNote] ∈ w.cureFacts

theorem holding (w : World) (hf : Findings w) : (∀ i, Lacks w i → i = .auditorNote) → ¬ Unlawful w := by
  rintro h ⟨i, _, hl, hn⟩
  have hi := h i hl
  subst hi
  exact hn ⟨_, hf.f1, Or.inr rfl, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cureFacts := [.priorDoc .auditResult [.auditorNote]] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2017Du51174
