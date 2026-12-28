import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2000-09-08 선고 99두11257 (도시계획시설(공공공지)결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-09-08_99두11257.md` (sha256 `ff1003973d8c443c…`).
문장 대장: `docs/admappeal27/ledger/99두11257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C99Du11257

namespace I1

/-!
## 쟁점 99두11257-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s18] 원문: "그로부터 행정심판법 제18조 제1항에 정한 90일 이내에 행정심판청구를 하지 아니하여 그 심판청구기간이 현행 행정소송법의 시행일인 1998. 3. 1. 이전에 경과된 이상"

이 판결이 스스로 세운 법리로 증명함: general_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 1997. 11. 19. 원고 소유의 이 사건 대지에 대한 도시계획시설결정을 관보에 고시하였고" -/
  f1 : w.known = some (.general 19971125)

theorem holding (w : World) (hf : Findings w) : ∃ k, Started w k := by
  refine ⟨19971125, Or.inl ?_⟩
  simp [hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.general 19971125) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C99Du11257
