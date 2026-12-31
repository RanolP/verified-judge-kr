import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2026-04-30 선고 2025두35812 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-30_2025두35812.md` (sha256 `6a38a06d9ee104cf…`).
문장 대장: `docs/gift38/ledger/2025두35812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2025Du35812

namespace I1

/-!
## 쟁점 2025두35812-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s20] 원문: "원심의 판단에 상고이유 주장과 같이 이 사건 법률 규정과 이 사건 시행령 규정에 관한 법리를 오해하거나 판단을 누락한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "주주배정 방식에 의한 신주발행" -/
  f1 : w.basis = some .capIncrease
  /-- [s18] 원문: "신주발행 당시 소외 2 회사 발행주식총수의 100분의 30 이상을 출자하고 있는 상태" -/
  f2 : ∃ p, w.forfeiterPct = some p ∧ 30 ≤ p
  /-- [s18] 원문: "원고는 당시 소외 2 회사의 이사였으므로" -/
  f3 : w.takerOffice = some .director
  /-- [s18] 원문: "2018. 12. 19. 결의한 주주배정 방식에 의한 신주발행" -/
  f4 : w.resolvedOn = some 20181219

theorem holding (w : World) (hf : Findings w) : ForfeiterRelated w := by
  exact ⟨hf.f1, hf.f2, ⟨_, hf.f3⟩, _, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    forfeiterPct := some 30
    takerOffice := some .director
    resolvedOn := some 20181219 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2025Du35812
