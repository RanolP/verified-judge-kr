import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1996-11-12 선고 96누7519 (토지분할거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-11-12_96누7519.md` (sha256 `8631fefbe0c40adf…`).
문장 대장: `docs/plan48/ledger/96누7519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C96Nu7519

namespace I1

/-!
## 쟁점 96누7519-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s10] 원문: "확정판결에 따른 토지분할신청을 거부한 이 사건 처분이 위법하다고 판단한 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: judgment_split
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "개정 전의 도시계획법시행령 제5조 제3항 단서가 위 개정으로 삭제되었다고 하더라도" -/
  f1 : w.law = some .old
  /-- [s9] 원문: "위 확정판결에 따라 그 점유토지를 분할한 다음 소유권이전등기를 경료하기 위하여" -/
  f2 : w.act = some .split
  /-- [s9] 원문: "승소판결을 받아 그 판결이 확정되었고, 이에 원고는 위 확정판결에 따라 그 점유토지를 분할한" -/
  f3 : w.byJudgment = some true
  /-- [s9] 원문: "1995. 8.경 피고에게 지적법에 따른 토지분할신청을 하였다" -/
  f5 : w.splitRegime = some .from199504

theorem holding (w : World) (hf : Findings w) : PermitExempt w := by
  simp [PermitExempt, JudgmentSplit, hf.f1, hf.f2, hf.f3, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .split
    byJudgment := some true
    splitRegime := some .from199504 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C96Nu7519
