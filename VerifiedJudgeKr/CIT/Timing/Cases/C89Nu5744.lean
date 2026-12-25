import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-08-28 선고 89누5744 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-28_89누5744.md` (sha256 `72b6991abb369dc9…`).
문장 대장: `docs/cit40/ledger/89누5744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C89Nu5744

namespace I1

/-!
## 쟁점 89누5744-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 매출수익에 대응하는 비용의 귀속(구법 제17조⑥ 개별대응, 회수기일 도래 기준) 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "판매수수료를 지급하여온" -/
  f1 : w.item = Item.cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C89Nu5744
