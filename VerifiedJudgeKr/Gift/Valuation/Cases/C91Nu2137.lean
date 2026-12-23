import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-03-23 선고 91누2137 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-23_91누2137.md` (sha256 `3a2188dbe0b7d44b…`).
문장 대장: `docs/inh60/ledger/91누2137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu2137

namespace I1

/-!
## 쟁점 91누2137-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "위 선박의 상속재산가액은 위 시가로 보아야 한다고 판단한 것은 정당하고 거기에 소론과 같은 법리오해의 위법이 없다"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항, 구 시행령 제5조의2 제3호(근저당권이 설정된 재산을 피담보채권최고액으로 평가하는 특례)의 적용을, 채권최고액이 실제가액보다 크다는 것을 납세의무자가 증명하여 벗어날 수 있는지다. 규칙은 이 특례(현행 법 제66조)를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 채권최고액에 따른 평가를 나타낼 수 없다. 법원은 채권최고액이 '상속개시 당시의 시가보다 훨씬 큰 금액'이라고 했을 뿐 그 시가가 어떤 가액 자료(매매·감정 등)에서 나온 것인지, 과세관청이 어떻게 평가했는지를 말하는 구절이 없어 ¬ HardToAssess w도 끌어낼 수 없다('시가가 있다'는 것을 통째로 판단 전제로 받으면 목표를 되풀이하게 된다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1988.12.26. 법률 제4022호로 개정되기 전의 것) 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "이 사건 상속개시 당시의 시가" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "이 사건 제1화영호 선박" -/
  f3 : w.asset = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .other }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu2137
