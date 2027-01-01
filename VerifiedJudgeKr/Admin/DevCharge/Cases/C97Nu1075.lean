import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1997-07-25 선고 97누1075 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-07-25_97누1075.md` (sha256 `f13e799feefbf93b…`).
문장 대장: `docs/devcharge5/ledger/97누1075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu1075

namespace I1

/-!
## 쟁점 97누1075-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s8] 원문: "법 부칙 제2조의 규정에 따라 개발부담금 부과대상에서 제외된다"

이 판결이 스스로 세운 법리로 증명함: used_before_act
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "시행일(1990. 1. 1.) 전에 이미 공장용지로 조성하여 공장의 부속토지로 사용하고 있었던 사실" -/
  f1 : w.usedBeforeAct = some true
  /-- [s8] 원문: "1989. 10. 10. 산업기지개발촉진법" -/
  f2 : w.permitDate = some 19891010

theorem holding (w : World) (hf : Findings w) : ¬ Covered w := by
  refine not_covered_of_done w ⟨Or.inr hf.f1, fun d hd => ?_⟩
  rw [hf.f2] at hd
  cases hd
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedBeforeAct := some true
    permitDate := some 19891010 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu1075
