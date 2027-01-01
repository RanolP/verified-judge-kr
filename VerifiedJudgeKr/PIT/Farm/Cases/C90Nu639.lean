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

이 판결이 스스로 세운 법리로 증명함: swap_resale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "양도당시 시행하던 위 소득세법 제5조 제6호 (차)목" -/
  f1 : w.basis = .pit5swap
  /-- [m1] 원문: "구 소득세법시행령 (1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제7항" -/
  f2 : w.decreeBefore = some 12564
  /-- [s9] 원문: "(1) 내지 (8) 농지 등을 매입함으로써 그 뒷편에 위치한 위(9) 내지 (20) 농지 등이 한 묶음이 되게 하여 매각하는 것이 높은 대가를 받는 데 유리하다고 보고 1986.6.16과 같은 해 9.3.의 두차례에 걸쳐 (1) 내지 (8)의 농지 등을 매수 취득하였다가 같은 해 7.23.부터 같은 해 10.23. 사이에 4차례에 걸쳐 예상했던대로 많은 양도차익을 남기며" -/
  f3 : w.boughtToResell = some true

theorem holding (w : World) (hf : Findings w) : ¬ Requisite w := by
  simp only [Requisite, hf.f1]
  exact fun h => h.2.1.2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5swap
    decreeBefore := some 12564
    boughtToResell := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu639
