import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1987-03-24 선고 84누134 (법인세등부과처분무효확인등)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_84누134.md` (sha256 `4aaa9b9de3db8148…`).
문장 대장: `docs/adm19/ledger/84누134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C84Nu134

namespace I1

/-!
## 쟁점 84누134-1 — hold-out(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s16] 원문: "그 대상이 되는 처분이 존재하지 아니하는 것에 대한 것으로서 부적법하다고 판단하였는 바"

이 판결이 스스로 세운 법리로 증명함: unnotified
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "과세처분중 추가결정된 부분" -/
  f1 : w.act = some (.determination .second)
  /-- [s15] 원문: "이를 원고에게 납세고지서에 의하여 통지하거나 기타 그 과세표준이나 세액등을 통지하지 않고" -/
  f2 : w.second.noticed = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .unnotified .second hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    second := { noticed := some false } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C84Nu134
