import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-04-23 선고 90누5795 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누5795.md` (sha256 `66253b3b8822b2f9…`).
문장 대장: `docs/inh60/ledger/90누5795.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu5795

namespace I2

/-!
## 쟁점 90누5795-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s12] 원문: "원심이 피고가 과세시가표준액에 따라 평가한 가액을 근거로 한 이 사건 증여세과세처분은 위법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 시가를 산정하기 어려워 보충적 평가방법을 택할 수밖에 없었다는 점의 입증책임이 과세관청에 있는데 그 입증이 없다는 이유로 처분을 위법하다고 했고, 시가를 스스로 산정할 필요는 없다고 했다. 규칙의 ¬ Lawful w는 보충적 평가의 경우 시가인 가액 자료가 있거나(¬ HardToAssess w) 산식을 잘못 적용했을 것(¬ w.suppApplied)을 요구하는데, 규칙은 증명책임을 담지 않으며 판결문에는 시가로 볼 가액 자료가 하나도 나오지 않는다. '입증이 없다'를 ¬ HardToAssess w(시가가 있다)로 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31 법률 제4283호로 개정되기 전의 것) 제34조의5" -/
  f1 : w.act = some .old
  /-- [s12] 원문: "이 사건 증여세과세처분" -/
  f2 : w.cause = .gift
  /-- [s12] 원문: "피고가 과세시가표준액에 따라 평가한 가액을 근거로 한 이 사건 증여세과세처분" -/
  f3 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C90Nu5795
