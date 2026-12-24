import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1992-09-22 선고 91누13571 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-22_91누13571.md` (sha256 `57d94da633a8e5e7…`).
문장 대장: `docs/nts14/ledger/91누13571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C91Nu13571

namespace I3

/-!
## 쟁점 91누13571-3 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s23] 원문: "책임을 다하였다고 볼 수 없으므로"

**미증명** (rule_gap): 감자·무상증자가 가장행위나 조세회피행위라는 주장이 증명되지 않았다는 것과, 법률의 개별 부인규정 없이는 부인할 수 없다는 것이 이유다. 증명책임·부인규정 열거를 담는 규칙이 없다. 뒤의 국세기본법 §14③(2008)으로 이 법리의 범위가 달라졌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1987.8.12." -/
  f1 : w.date = some 19870812

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19870812 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C91Nu13571
