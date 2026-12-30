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

**미증명** (vocab_gap): 원고는 심판을 청구하지 않았다. 청구가 없는 채 90일이 지난 것을 담을 목표가 없고, 증명되는 것은 고시가 효력을 낸 날부터 기간이 시작했다는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 1997. 11. 19. 원고 소유의 이 사건 대지에 대한 도시계획시설결정을 관보에 고시하였고" -/
  f1 : ∃ k, w.known = some (.general k) ∧ 19971119 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ k, Started w k := by
  obtain ⟨k, hk, _⟩ := hf.f1
  exact ⟨k, Or.inl (by simp [hk])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.general 19971125) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C99Du11257
