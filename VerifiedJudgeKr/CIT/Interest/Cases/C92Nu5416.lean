import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-11-10 선고 92누5416 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-11-10_92누5416.md` (sha256 `54b8004529aa20ad…`).
문장 대장: `docs/cit28/ledger/92누5416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C92Nu5416

namespace I1

/-!
## 쟁점 92누5416-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s18] 원문: "위와 같은 취지로 판단한 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: interbank_borrowing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "타금융기관으로부터 당좌차월 등의 방법으로 금원을 차용" -/
  f1 : w.fromSpecificLender = true

theorem holding (w : World) (hf : Findings w) : CountedBorrowing w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fromSpecificLender := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C92Nu5416
