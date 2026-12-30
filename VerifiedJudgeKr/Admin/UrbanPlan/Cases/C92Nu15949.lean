import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1994-06-14 선고 92누15949 (토지분할불가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-06-14_92누15949.md` (sha256 `65d91e6f91b77d36…`).
문장 대장: `docs/plan48/ledger/92누15949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C92Nu15949

namespace I1

/-!
## 쟁점 92누15949-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s11] 원문: "확정판결에 기한 토지분할에 관한 법리를 오해한 위법이 있다고 아니할 수 없고"

이 판결이 스스로 세운 법리로 증명함: judgment_split
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "도시계획법 제4조 제1항 제3호 및 동법시행령 제5조 제3항에서 규정하고 있는" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "이 사건 토지를 분할할 경우" -/
  f2 : w.act = some .split
  /-- [s11] 원문: "그러한 분할신청은 비록 확정판결에 기한 것일지라도" -/
  f3 : w.byJudgment = some true
  /-- [s11] 원문: "건축법상의 기준에 미달되게 되는 사실을 인정" -/
  f4 : w.belowMinLot = some true
  /-- [s11] 원문: "동법시행령 제5조 제3항 규정의 취지는 확정판결에 기한 토지분할의 경우에는" -/
  f5 : w.splitRegime = some .before199207

theorem holding (w : World) (hf : Findings w) : PermitExempt w := by
  simp [PermitExempt, JudgmentSplit, hf.f1, hf.f2, hf.f3, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .split
    byJudgment := some true
    belowMinLot := some true
    splitRegime := some .before199207 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C92Nu15949
