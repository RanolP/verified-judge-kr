import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1991-04-23 선고 90누6293 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누6293.md` (sha256 `4a6b6b8e8684cd54…`).
문장 대장: `docs/farm69/ledger/90누6293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu6293

namespace I1

/-!
## 쟁점 90누6293-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s8] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제5조 제6호 (차)목" -/
  f1 : w.basis = .pit5swap
  /-- [s8] 원문: "1987.8.18. 양도한 사실" -/
  f2 : w.transferDate = some 19870818

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 원고가 위 부동산을 농지로 자경하였음을 인정할 만한 증거가 없으므로" -/
  a1 : ∀ s, s ∈ w.spells → s.tiller = .unknown ∨ s.tiller = .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  simp only [Requisite, hf.f1]
  intro h
  obtain ⟨s, hs, ⟨ht, _⟩, _⟩ := h.2.2.2.2.2.1
  rcases ha.a1 s hs with h' | h' <;> rw [h'] at ht <;> exact ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5swap
    transferDate := some 19870818 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu6293
