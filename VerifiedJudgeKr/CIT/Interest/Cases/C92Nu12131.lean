import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1993-02-23 선고 92누12131 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-02-23_92누12131.md` (sha256 `e741cf919ae9de91…`).
문장 대장: `docs/cit28/ledger/92누12131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C92Nu12131

namespace I1

/-!
## 쟁점 92누12131-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s33] 원문: "무상주는 위 법령의 적용대상에서 제외되는 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: free_share_pre1990
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이익준비금을 자본에 전입함에 따라 무상으로 취득하여 보유하고 있던 주식" -/
  f1 : w.freeShare = true
  /-- [s7] 원문: "1987.-1989. 사업년도분" -/
  f2 : w.fiscalYear = some 1989

theorem holding (w : World) (hf : Findings w) : ¬ ShareTarget w := by
  intro h
  exact h.2.2.1 ⟨hf.f1, 1989, hf.f2, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    freeShare := true
    fiscalYear := some 1989 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C92Nu12131
