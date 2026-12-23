import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1992-07-10 선고 91누12585 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-10_91누12585.md` (sha256 `00d340c9143d103d…`).
문장 대장: `docs/inh60/ledger/91누12585.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu12585

namespace I1

/-!
## 쟁점 91누12585-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "같은 취지의 원심판단은 옳고 거기에 소론과 같은 위법이 없으므로"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항, 구 시행령 제5조의2 제3호(근저당권이 설정된 재산을 피담보채권최고액으로 평가하는 특례)가 채무자와 부동산 소유자가 다른 경우에도 적용되는지다. 규칙은 이 특례(현행 법 제66조)를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 채권최고액에 따른 평가를 나타낼 수 없다. 또 판결문에는 이 사건 부동산, 근저당권, 과세관청의 평가 내용, 상속개시일을 말하는 사실 문장이 없다(s8·s9는 법령의 취지와 일반 법리뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제9조 제4항" -/
  f1 : w.act = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu12585
