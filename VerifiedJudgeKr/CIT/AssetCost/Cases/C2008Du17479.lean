import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-07-14 선고 2008두17479 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2008두17479.md` (sha256 `fad69a92255bcd88…`).
문장 대장: `docs/cit41/ledger/2008두17479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du17479

namespace I2

/-!
## 쟁점 2008두17479-2 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s16] 원문: "그와 같이 한 원심의 결론은 결국 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고가 조합원들로부터 대지와 주택 등을 출자받아 이 사건 재건축아파트 1개동 78세대를 건축하여" -/
  f1 : w.unionBuiltOnContributed = true
  /-- [s15] 원문: "나머지 34세대는 일반 분양하여" -/
  f2 : w.soldToPublic = true
  /-- [s15] 원문: "그로 인한 수입금을 조합원들에게 지분비율에 따라 배분하되 각 조합원이 납부할 건축비에 충당한 사실" -/
  f3 : w.proceedsForMembers = true
  /-- [s15] 원문: "원고가 2001 내지 2002 사업연도에 얻은 소득" -/
  f4 : w.incomeYears = [2001, 2002]

theorem holding (w : World) (hf : Findings w) : UnionHasIncome w := by
  exact ⟨hf.f1, hf.f2, hf.f3, by simp [hf.f4], by simp [hf.f4]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unionBuiltOnContributed := true
    soldToPublic := true
    proceedsForMembers := true
    incomeYears := [2001, 2002] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2008Du17479
