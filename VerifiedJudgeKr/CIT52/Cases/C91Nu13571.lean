import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1992-09-22 선고 91누13571 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-22_91누13571.md` (sha256 `57d94da633a8e5e7…`).
문장 대장: `docs/cit52/ledger/91누13571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C91Nu13571

namespace I3

/-!
## 쟁점 91누13571-3 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s23] 원문: "이러한 가장행위 또는 조세회피행위의 요건충족에 관한 주장 입증책임은 주장자인 피고에게 있는데도 피고는 이러한 책임을 다하였다고 볼 수 없으므로 소론과 같은 위법이 있다고 할 수 없다"

**미증명** (no_facts): 법원은 무상감자·무상증자가 구 시행령 제46조 제2항 각 호(제9호 포함)의 요건에 맞아야 부인할 수 있다고만 하고, 그 요건 충족에 관한 주장·입증책임을 피고가 다하지 않았다는 이유로 상고이유를 배척했다. 특수관계 부존재, 이익분여 부존재(¬ w.benefitToRelated), 경제적 합리성 존재 가운데 어느 것도 인정하거나 판단한 구절이 없다(s24는 오히려 경제적 합리성이 없는 거래형식이라고 주장할 여지가 있다고만 한다). 입증책임에 따른 결론은 World의 사실로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "일시취득한 자기주식을 소각한 후 주식소각으로 인한 감자차익을 자본준비금으로 적립하였다가 자본에 전입하여 잔여 한국인 주주들의 주식소유지분비율대로 무상분배하였다는 것" -/
  f1 : w.form = .capital
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .capital }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C91Nu13571
