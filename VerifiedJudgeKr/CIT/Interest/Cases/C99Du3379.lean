import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-08-20 선고 99두3379 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-08-20_99두3379.md` (sha256 `68e414b0105ba9f9…`).
문장 대장: `docs/cit28/ledger/99두3379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du3379

namespace I1

/-!
## 쟁점 99두3379-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s12] 원문: "위에서 본 법리에 따른 것으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: per_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "한 울타리 안에 있고" -/
  f1 : w.sameBoundary = some true
  /-- [s11] 원문: "각 건물은 상당한 거리를 두고 있고 서로간의 연결통로도 없으며" -/
  f2 : w.buildingsAdjacent = some false

theorem holding (w : World) (hf : Findings w) : JudgedPerBuilding w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameBoundary := some true
    buildingsAdjacent := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C99Du3379
