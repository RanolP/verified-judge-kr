import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2017-01-25 선고 2016두50686 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-01-25_2016두50686.md` (sha256 `60e1405be96b7b0c…`).
문장 대장: `docs/pit101/ledger/2016두50686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2016Du50686

namespace I1

/-!
## 쟁점 2016두50686-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s29] 원문: "경제적 합리성이 없는 비정상적인 거래에 해당한다고 보기 어렵다"

**미증명** (rule_gap): 다툼은 수수료 지급의 경제적 합리성인데, 법원의 말("비정상적인 거래에 해당한다고 보기 어렵다")이 곧 결론이라 전제로 받지 않았다. 합리성을 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s14] 원문: "분양대행수수료 6,600만 원" -/
  f2 : w.deal = .otherDeal
  /-- [s16] 원문: "양도소득을 산정하여" -/
  f3 : w.income = .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    deal := .otherDeal
    income := .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2016Du50686
