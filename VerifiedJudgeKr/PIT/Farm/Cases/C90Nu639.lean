import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-05-22 선고 90누639 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-22_90누639.md` (sha256 `60b33535c8b89bbd…`).
문장 대장: `docs/farm69/ledger/90누639.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu639

namespace I1

/-!
## 쟁점 90누639-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s11] 원문: "양도당시 시행하던 위 소득세법 제5조 제6호 (차)목과 구 소득세법시행령 제14조 제7항에 해당하지 아니한다는 원심의 판단은 정당하다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "양도당시 시행하던 위 소득세법 제5조 제6호 (차)목과 구 소득세법시행령 제14조 제7항에 해당하지 아니한다는 원심의 판단" -/
  f1 : w.basis = .pit5swap
  /-- [m1] 원문: "구 소득세법시행령 (1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제7항" -/
  f2 : w.decreeBefore = some 12564

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "자경농가로서 소유하던 농지를 경작상의 필요에 의하여 대토하기 위하여 매각, 양도한 것이라고 볼 수 없고" -/
  a1 : ¬ w.farmingNeed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  simp only [Requisite, hf.f1]
  exact fun h => ha.a1 h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5swap
    decreeBefore := some 12564 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu639
