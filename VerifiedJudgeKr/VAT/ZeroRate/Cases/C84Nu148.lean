import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1984-09-25 선고 84누148 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-25_84누148.md` (sha256 `d08c2c19840a4941…`).
문장 대장: `docs/vat21/ledger/84누148.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C84Nu148

namespace I1

/-!
## 쟁점 84누148-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s14] 원문: "이 영세율 해당 재화의 공급가액"

**미증명** (no_facts): 먼저 공급한 것이 내국신용장 개설을 전제로 했다는 문장(localCredit := openedAfter의 근거)과, 징수질서를 해하는 특별한 사정이 없다는 문장(¬orderHarmRecognized)이 없다. 원심 a8의 '내국신용장 개설이 지연됨에 따라'는 개설을 전제로 주문·공급했다고 적은 말이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1981년도 제1. 2기에" -/
  f1 : w.supplyYear = some 1981

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 1981 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C84Nu148
