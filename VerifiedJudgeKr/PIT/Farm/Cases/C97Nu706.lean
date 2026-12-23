import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1998-09-22 선고 97누706 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-09-22_97누706.md` (sha256 `51113810361f1c55…`).
문장 대장: `docs/farm69/ledger/97누706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C97Nu706

namespace I1

/-!
## 쟁점 97누706-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s12] 원문: "원심의 위와 같은 사실인정 및 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: temporary_fallow
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 삭제되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 이주민들에 의해 부득이하게 일시적으로 휴경상태에 있었다고 할 것이므로" -/
  a1 : w.temporaryFallow

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FarmlandAt w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    temporaryFallow := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C97Nu706
