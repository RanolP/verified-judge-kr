import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2008-12-24 선고 2008마1608 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-12-24_2008마1608.md` (sha256 `6bbafa4aa18b1d12…`).
문장 대장: `docs/prov288/ledger/2008마1608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ma1608

namespace I1

/-!
## 쟁점 2008마1608-1 — 검증용(사후 검증)

법원의 결론: 집행기간 2주를 넘기지 않았거나 그 제한이 적용되지 않는다
[s6] 원문: "그 간접강제결정에 기한 강제집행을 반드시 가처분결정이 송달된 날로부터 2주 이내에 할 필요는 없다"

**미증명** (rule_gap): 가처분결정과 동시에 한 간접강제결정은 독립된 집행권원이라 배상금 집행에 2주의 집행기간이 적용되지 않는다는 이 판결의 법리가 규칙에 없다. Basis에는 보전처분 재판(order)과 화해권고결정(settlement)뿐이어서 옮길 값이 없고, order로 적으면 법원과 반대 결론이 난다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부대체적 작위채무의 이행을 명하는 가처분결정과 함께" -/
  f1 : w.measure = some .injunction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2008Ma1608
