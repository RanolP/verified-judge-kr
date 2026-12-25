import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2014-07-24 선고 2011두14227 (종합토지세부과처분등무효확인)

원문: precedent-kr `세무/대법원/대법원_2014-07-24_2011두14227.md` (sha256 `d1ab8bcad84e45ee…`).
문장 대장: `docs/nts55/ledger/2011두14227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2011Du14227

namespace I1

/-!
## 쟁점 2011두14227-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s22] 원문: "이 사건 종합소득세 부과처분 취소청구 부분은 제소기간을 경과하여 부적법하다"

이 판결이 스스로 세운 법리로 증명함: no_second_claim, reinvestigation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고에게 이 사건 종합소득세 부과처분을 하였고" -/
  f1 : w.tax = .national
  /-- [s16] 원문: "2008. 5. 2. 조세심판원장에 심판청구를 하였다" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s17] 원문: "재조사하여 그 결과에 따라 과세표준과 세액을 경정하라는 취지의 이 사건 재조사결정을 하였고" -/
  f3 : (w.claim .tribunal).reinvest = true
  /-- [s17] 원문: "2008. 12. 12. 원고에게 ‘원고가 소외 회사의 실질적 대표자로 판단된다’는 이유로 이 사건 종합소득세 부과처분이 정당하다는 내용의 재조사결과를 통지하였다" -/
  f4 : ∃ d, (w.claim .tribunal).followup = some d ∧ toDays d ≤ toDays 20090309
  /-- [s18] 원문: "2010. 1. 27. 이 사건 종합소득세 부과처분의 취소 등을 구하는 이 사건 소를 제기하였다" -/
  f5 : w.suitFiled = some 20100127

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  obtain ⟨d, hd, hle⟩ := hf.f4
  refine unlawful_of_suitLate w (suitLate_followup w .tribunal d 20100127 (Or.inl hf.f1) (.filed _ hf.f5)
    (Or.inl ⟨rfl, hf.f2⟩) hf.f3 hd (Or.inl (by decide)) ?_)
  apply not_suitWithin_of_gap
  have h : toDays 20090309 + 96 < toDays 20100127 := by decide
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, reinvest := true, followup := some 20081212 }
      | _ => {}
    suitFiled := some 20100127 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20081212, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2011Du14227
