import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-11-12 선고 97누11850 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-11-12_97누11850.md` (sha256 `6e9d64f2ce3766d6…`).
문장 대장: `docs/devcharge5/ledger/97누11850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu11850

namespace I1

/-!
## 쟁점 97누11850-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심으로서는 이 사건 상수도 공사비 및 그 시설부담금이 이 사건 아파트 단지 경계선에서 200m지점을 초과하는 부분에 대한 상수도 본관인입공사비 등인지 여부를 심리하였어야 함에도"

**미증명** (court_undetermined): 파기 사유가 된 상수도 공사비·시설부담금은 단지 경계선에서 200m를 넘는 부분의 것이면 개발비용이라고 하면서 그 여부를 심리하라고 환송했다(s16, s17). 도시가스 공사비 등은 개발비용이 아니라고 판단했으나(s11) 쟁점이 하나라 파기된 부분을 따랐다. 규칙은 승인조건에 따라 납부한 부담금이면 곧바로 Deductible을 내므로, 원래 지방자치단체가 부담할 부분인지를 더 물은 이 판결보다 넓다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "시설부담금 53,920,000원" -/
  f1 : w.costKind = some .levy
  /-- [s15] 원문: "합계 금 384,955,000원을 납부하였음" -/
  f2 : w.spent = some true
  /-- [s15] 원문: "공사비를 원고로 하여금 피고에게 납부하도록 하는 것을 그 승인조건으로 하였고" -/
  f3 : w.byLawOrCondition = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costKind := some .levy
    spent := some true
    byLawOrCondition := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu11850
