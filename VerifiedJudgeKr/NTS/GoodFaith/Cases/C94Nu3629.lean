import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-07-28 선고 94누3629 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-07-28_94누3629.md` (sha256 `af65dcd567660fec…`).
문장 대장: `docs/nts15/ledger/94누3629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu3629

namespace I1

/-!
## 쟁점 94누3629-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s9] 원문: "위반된 것이라고 볼 수는 없다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: reliance_practice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사업상의 필요에 따라 소외 회사의 주식을 인수한 사실이 인정되므로" -/
  f1 : w.actMotive = some .ownNeed

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_ownNeed w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actMotive := some .ownNeed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu3629
