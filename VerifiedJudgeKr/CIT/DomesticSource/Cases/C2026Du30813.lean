import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2026-09-03 선고 2026두30813 (법인세원천징수처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2026-09-03_2026두30813.md` (sha256 `64fa305ed0d0c226…`).
문장 대장: `docs/cit93/ledger/2026두30813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2026Du30813

namespace I1

/-!
## 쟁점 2026두30813-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s41] 원문: "원심의 판단"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 지급금액이 상표 사용의 대가인지 영업이익률 정산(이전가격 조정)인지가 다툼이고, 그 대가성 판단이 곧 결론이다. 상표의 국내 사용만으로 원천을 증명하면 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "국내원천 사용료소득에 해당한다는 이유로" -/
  f1 : w.asserted = .royalty
  /-- [s36] 원문: "간판" -/
  f2 : w.usedInKR = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    usedInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2026두30813-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s46] 원문: "원심의 판단"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 제공받은 것이 (나)목 노하우인지가 쟁점이고, 법원은 제반 사정을 종합해 "노하우에 해당한다"고 판단했다. 비공개성 같은 원자 사실에서 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "국내원천 사용료소득에 해당한다는 이유로" -/
  f1 : w.asserted = .royalty
  /-- [s36] 원문: "간판" -/
  f2 : w.usedInKR = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    usedInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C2026Du30813
