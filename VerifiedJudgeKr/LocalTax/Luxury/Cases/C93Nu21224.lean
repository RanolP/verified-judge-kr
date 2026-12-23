import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1995-04-28 선고 93누21224 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-28_93누21224.md` (sha256 `ef4c608f8edeadf6…`).
문장 대장: `docs/lux13/ledger/93누21224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C93Nu21224

namespace I1

/-!
## 쟁점 93누21224-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "오피스텔에 대한 별장여부의 판단에 있어서 입증책임과 채증법칙의 법리를 오해하였거나 그에 대한 심리를 다하지 아니하여 판결결과에 영향을 미친 위법을 저질렀다고 아니할 수 없다"

**미증명** (court_undetermined): 대법원은 별장에 해당한다고 확정하지 않았다. 반증이 없는 한 별장의 용도로 취득한 것으로 추정함이 경험칙에 맞는다고 하면서, 원고들이 업무용으로 취득할 특별한 사정을 심리하지 않은 것이 입증책임·채증법칙 오해 또는 심리미진이라며 파기환송했다. 휴양·피서·위락 용도 사용(leisureUse)에 관한 법원의 확정적 판단이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "위 개별실에는 그 안에서 숙식을 할 수 있는 시설이 되어 있어 주거용으로 사용할 수 있고" -/
  f1 : w.habitable = true
  /-- [s7] 원문: "원고들이 상시 주거용에 사용하지 아니하는 사실은 당사자 사이에 다툼이 없다고 한 후" -/
  f2 : w.residedIn = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    habitable := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C93Nu21224
