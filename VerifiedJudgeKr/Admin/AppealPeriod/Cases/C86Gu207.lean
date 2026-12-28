import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대구고등법원 1988-04-06 선고 86구207 (행정심판법 제18조 제5항이 구 지방세법(1988.4.6 법률 제4007호로 개정되기 전의 것)상의 심사청구기간에 적용되는지 여부)

원문: precedent-kr `일반행정/하급심/대구고등법원_1988-04-06_86구207.md` (sha256 `193472f00cc3d04e…`).
문장 대장: `docs/admappeal27/ledger/86구207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C86Gu207

namespace I1

/-!
## 쟁점 86구207-1 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s9] 원문: "원고의 위심사청구는 그 기간이 지나서 제기된 것으로서 부적법하다 할 것이다"

**미증명** (rule_gap): 지방세법의 심사청구 기간은 이의신청 결정기간(60일)이 지난 날부터 60일이어서, 안 날·있은 날부터 세는 규칙에 그 기산점이 없다. 또 법원은 지방세 불복절차에는 행정심판법의 오고지 조항(제18조 제5항)이 적용되지 않는다고 했는데, 규칙은 다른 법률이 정한 절차에 그 조항이 적용되는지를 정하지 않는다(toldApplies).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1986. 3. 25.에 심사청구를 제기한 사실을 인정할 수 있고" -/
  f1 : w.filed = some 19860325

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19860325 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C86Gu207
