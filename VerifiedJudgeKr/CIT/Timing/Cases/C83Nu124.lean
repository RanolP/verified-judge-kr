import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1984-10-23 선고 83누124 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-23_83누124.md` (sha256 `9d950fbb0274f944…`).
문장 대장: `docs/cit40/ledger/83누124.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C83Nu124

namespace I1

/-!
## 쟁점 83누124-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 1975 사업연도 기간은 원심 81구284 a10(1975. 1. 1.~12. 31.)에 있다. 문제된 수익은 1972~1974년에 출판업으로 얻었다고만 하고, 거래 유형(상품 인도 등)과 귀속 기준일이 되는 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1975사업년도 소득에 포함시켜 이 사건 법인세부과처분을 하였는" -/
  f1 : w.disp = true
  /-- [s13] 원문: "출판업의 경영으로 얻은 수익" -/
  f2 : w.item = Item.other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := Item.other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C83Nu124
