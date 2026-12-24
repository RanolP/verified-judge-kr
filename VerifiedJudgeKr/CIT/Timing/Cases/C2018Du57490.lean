import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2020-04-09 선고 2018두57490 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-09_2018두57490.md` (sha256 `8fc44a63c7609fbd…`).
문장 대장: `docs/cit40/ledger/2018두57490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2018Du57490

namespace I4

/-!
## 쟁점 2018두57490-4 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): "2006 사업연도"의 기간이 판결문에 없다. 공사별 지체상금 발생일도 확정되지 않았다(환송).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2006 사업연도 귀속분 법인세(가산세 포함) 부과처분" -/
  f1 : w.disp = true
  /-- [s60] 원문: "합계 9,727,000,000원의 지체상금채권을 가지게 되었다" -/
  f2 : w.item = Item.claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := Item.claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Timing.Cases.C2018Du57490
