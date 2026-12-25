import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1986-10-28 선고 86누147 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-10-28_86누147.md` (sha256 `f1536683f5b4b70f…`).
문장 대장: `docs/adm19/ledger/86누147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C86Nu147

namespace I1

/-!
## 쟁점 86누147-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s9] 원문: "가산금 및 중가산금의 납부독촉이 부당하거나 그 절차에 하자가 있는 경우에는 그 징수처분에 대하여도 취소소송에 의한 불복이 가능하다"

이 판결이 스스로 세운 법리로 증명함: demand
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 가산금등의 납부독촉처분(징수처분)" -/
  f1 : w.act = some .surchargeDemand

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .surchargeDemand hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .surchargeDemand }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C86Nu147
