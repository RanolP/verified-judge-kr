import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2000-09-08 선고 98두16149 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-08_98두16149.md` (sha256 `39d8b1d22c20918f…`).
문장 대장: `docs/adm19/ledger/98두16149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C98Du16149

namespace I1

/-!
## 쟁점 98두16149-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s11] 원문: "1994년 귀속 종합소득세 부과처분의 취소를 구하는 부분은 위 1996. 8. 16. 자 증액경정처분에 흡수되어 소멸된 처분을 쟁송의 대상으로 삼은 것이어서 부적법하다"

이 판결이 스스로 세운 법리로 증명함: absorb
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1994년 귀속 종합소득세 부과처분의 취소를 구하는 부분" -/
  f1 : w.act = some (.determination .first)
  /-- [s11] 원문: "과세표준과 세액을 증액결정하여 부과고지" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .absorbed hf.f1 (.stated hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C98Du16149
