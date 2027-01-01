import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1995-12-08 선고 95누2777 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-08_95누2777.md` (sha256 `85ac471d136938b6…`).
문장 대장: `docs/pit80/ledger/95누2777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C95Nu2777

namespace I1

/-!
## 쟁점 95누2777-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "추계조사결정에 관한 법리를 오해하여 판결의 결과에 영향을 미친 위법이 있다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "임의로 이들을 다른 물건과 함께 쓰레기장에 버려 멸실된 것" -/
  f1 : w.booksDestroyed = true

theorem holding (w : World) (hf : Findings w) : (w.noOtherEvidence = true → EstimateAllowed w) := by
  intro h
  exact ⟨Or.inl hf.f1, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booksDestroyed := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C95Nu2777
