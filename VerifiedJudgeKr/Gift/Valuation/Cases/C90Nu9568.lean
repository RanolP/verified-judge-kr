import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-05-14 선고 90누9568 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-14_90누9568.md` (sha256 `28714a6fc5baaf9a…`).
문장 대장: `docs/inh60/ledger/90누9568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu9568

namespace I1

/-!
## 쟁점 90누9568-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "이 사건 과세처분은 위법한 것이라고 판단하였는바, 원심의 이와 같은 판단은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제2항의 '증여세부과 당시의 가액'이 어느 때의 가액인지(과세관청이 증여재산이 있음을 알고 증여세를 부과할 수 있었던 때)이고, 법원은 실제 부과 당시(1988. 12. 20.)의 배율방법 평가액으로 과세한 것이 위법하다고 했다. 규칙은 구 상속세법 제9조 제2항(신고하지 않은 경우의 평가 기준시점)을 옮기지 않았고, World의 baseDate는 상속개시일·증여일뿐이어서 '부과할 수 있었던 때'와 '실제 부과한 때'의 차이를 나타낼 수 없다. 또 부과할 수 있었던 때의 시가가 무엇인지(가액 자료), 증여일이 언제인지를 말하는 구절이 없어 ¬ HardToAssess w도 끌어낼 수 없다. 배율방법의 산식을 잘못 적용했다는 판단이 아니므로 ¬ w.suppApplied로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26 법률 제4022호로 개정되기 전의 것) 제34조의5, 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s12] 원문: "원고가 그의 시아버지로부터 이 사건 부동산을 증여받음에 있어서" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "특정지역에 있어서의 배율방법에 의하여 평가한 가액에 의하여 증여재산의 가액을 산정하여 증여세를 부과하였으니" -/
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

end I1

end VJK.Gift.Valuation.Cases.C90Nu9568
