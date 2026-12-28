import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2014-08-11 선고 2011마2482 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2014-08-11_2011마2482.md` (sha256 `917d3e5073245a45…`).
문장 대장: `docs/seiz246/ledger/2011마2482.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2011Ma2482

namespace I1

/-!
## 쟁점 2011마2482-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s11] 원문: "입법활동비, 특별활동비, 입법 및 정책개발비, 여비는 위 법률에서 정한 고유한 목적에 사용되어야 하며 이러한 성질상 압류가 금지된다고 봄이 타당하다"

**미증명** (rule_gap): 순환: 국회의원의 직무활동 비용을 담을 kind 값이 없다. 보조금(subsidy)으로 옮기면 구절보다 더 말하게 된다. 고유한 목적에만 써야 한다는 말은 성질상 압류금지라는 다툰 결론의 이유로 한 법원의 평가다. 직무수행 비용은 성질상 압류하지 못한다는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "채권압류 및 추심명령을 한 사법보좌관의 처분" -/
  f1 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011마2482-2 — 검증용(사후 검증)

법원의 결론: 2분의 1이 압류금지채권이다
[s17] 원문: "그 2분의 1에 해당하는 금액 또는 같은 호 단서에 따른 금액에 대하여는 압류하지 못한다고 보는 것이 타당하다"

**미증명** (rule_gap): 순환: 국회의원의 수당이 제246조 제1항 제4호의 급여채권인지가 다툼이고, kind = wage는 그 결론에서만 나온다. 계속적 역무의 보수라는 등의 사정에서 급여채권을 끌어내는 규칙이 없다. 또 HalfExempt는 명령이나 송달이 2005. 7. 28. 전인 급여에만 서는데, 그 날짜가 판결문에 없고 법원은 단서의 금액도 함께 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "채권압류 및 추심명령을 한 사법보좌관의 처분" -/
  f1 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Seizure.Cases.C2011Ma2482
