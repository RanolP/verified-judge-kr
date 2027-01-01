import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-09-14 선고 2000두406 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_2000두406.md` (sha256 `9a60fade5adea2ae…`).
문장 대장: `docs/nts15/ledger/2000두406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du406

namespace I1

/-!
## 쟁점 2000두406-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "국세기본법 제3조 제1항, 제18조 제2항에 관한 법리오해의 위법 또는 헌법상의 소급입법금지원칙과 재산권보장원칙에 위배한 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: expired_limitation, limitation_not_retro
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 제척기간에 관한 위의 규정들" -/
  f1 : w.ruleKind = .limitationPeriod
  /-- [s12] 원문: "개정 법률을 그 시행 후 최초로 증여세를 부과할 수 있는 날이 개시되는 것, 즉 제척기간의 진행이 시작되는 것부터 적용한다는 것" -/
  f2 : w.limitationScope = some .startsAfter

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w ∧ ¬ ExpiredLimitationBreach w := by
  exact ⟨no_retro_of_kind w (by simp [hf.f1]), by simp [ExpiredLimitationBreach, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ruleKind := .limitationPeriod
    limitationScope := some .startsAfter }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2000Du406
