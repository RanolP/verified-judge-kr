import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1990-05-11 선고 90누1335 (현역병입영처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-05-11_90누1335.md` (sha256 `05b7fe88bbef2b84…`).
문장 대장: `docs/mil88/ledger/90누1335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C90Nu1335

namespace I1

/-!
## 쟁점 90누1335-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s14] 원문: "그 판시이유는 수긍할 수 있는 것이고"

**미증명** (rule_gap): 처분 뒤의 소 제기와 복직만으로는 하자가 중대·명백하지 않다는 무효 판단이다. 중대·명백한지는 다툰 평가이고 무효와 취소를 가르는 규칙을 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "의무종사기간 중 퇴직한 자에 해당한다고 인정하고" -/
  f1 : w.basis = some .retired

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .retired }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C90Nu1335
