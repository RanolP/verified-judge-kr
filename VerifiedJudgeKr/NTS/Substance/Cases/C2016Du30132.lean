import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2019-12-24 선고 2016두30132 (법인세징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2019-12-24_2016두30132.md` (sha256 `434a063a27c8a4d6…`).
문장 대장: `docs/nts14/ledger/2016두30132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du30132

namespace I1

/-!
## 쟁점 2016두30132-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s24] 원문: "5% 제한세율이 적용되어야 한다"

**미증명** (rule_gap): 수익적 소유자(받은 소득을 타인에게 이전할 법적·계약상 의무 없이 사용·수익) 해당이 다툼이다. "이전 의무 없음" 판단 하나를 받으면 곧 결론이고, 인정사실에서 의무의 부존재를 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고 데카임모빌리언의 명의로 소유하였고" -/
  f1 : .holder ∈ w.titled
  /-- [s19] 원문: "경영상 의사결정을 하였고" -/
  f2 : .holder ∈ w.managed
  /-- [s16] 원문: "2007. 9." -/
  f3 : w.date = some 20070901

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    managed := [.holder],
    date := some 20070901 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2016Du30132
