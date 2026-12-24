import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2014-03-13 선고 2012두10611 (법인세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2014-03-13_2012두10611.md` (sha256 `aedb3bd6109f416d…`).
문장 대장: `docs/cit40/ledger/2012두10611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2012Du10611

namespace I1

/-!
## 쟁점 2012두10611-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s16] 원문: "원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: postEvent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 경정거부처분을 하고" -/
  f1 : w.disp = true
  /-- [s15] 원문: "2008. 7. 1.부터 2009. 3. 31.까지 3차에 걸쳐" -/
  f2 : ∃ d, w.cancelled = some d ∧ 20080701 ≤ d ∧ d ≤ 20090331

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "후발적 경정청구사유에 해당한다" -/
  a1 : w.unrealized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Struck w := by
  obtain ⟨c, hc, _⟩ := hf.f2
  exact Or.inl ⟨hf.f1, Or.inr ⟨c, hc, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    cancelled := some 20081001 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2012Du10611
