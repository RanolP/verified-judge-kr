import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2021-04-29 선고 2020다280890 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2020다280890.md` (sha256 `c06e83cb089d94e2…`).
문장 대장: `docs/plan48/ledger/2020다280890.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2020Da280890

namespace I1

/-!
## 쟁점 2020다280890-1 — 검증용(사후 검증)

법원의 결론: 도시계획시설사업의 시행자가 아니다
[s40] 원문: "피고를 사업시행자로 지정한 이 사건 인가처분이 무효이므로 이 사건 계약 체결 당시 사업시행자의 지위에 있지 아니하였던 피고"

이 판결이 스스로 세운 법리로 증명함: void_judgment, void_not_implementer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 국토계획법’이라 한다) 제86조 및 제88조에 따라" -/
  f1 : w.law = some .land
  /-- [s10] 원문: "피고를 사업시행자로 지정하고 실시계획을 인가ㆍ고시하였다" -/
  f2 : w.designated = some true
  /-- [s10] 원문: "제86조 및 제88조에 따라 피고를 사업시행자로 지정하고" -/
  f3 : w.selfExecuting = some false
  /-- [s37] 원문: "관련사건에서 이 사건 사업이 도시계획시설결정과 달리 공공적 성격과 거리가 먼 시설 운영에 관한 것에 해당한다는 등의 이유로 모두 무효임을 확인하는 판결이 선고되어 확정되었다" -/
  f4 : w.desigVoidJudgment = some true

theorem holding (w : World) (hf : Findings w) : ¬ Implementer w := by
  rintro (h | ⟨_, h⟩)
  · rw [hf.f3] at h; cases h
  · exact h (Or.inr (Or.inr hf.f4))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    designated := some true
    selfExecuting := some false
    desigVoidJudgment := some true
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2020Da280890
