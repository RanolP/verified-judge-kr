import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-08-19 선고 2001두10110 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-19_2001두10110.md` (sha256 `4a00b835135b2083…`).
문장 대장: `docs/inh60/ledger/2001두10110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2001Du10110

namespace I1

/-!
## 쟁점 2001두10110-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "이와 달리 이 사건 규정을 무효라고 판단한 원심판결에는 이 사건 규정에 대한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 구 상속세법시행령 제5조의2 제6호(임대료 환산가액과 임대보증금의 합계로 평가)가 모법의 위임범위를 벗어나 무효라고 할 수 없다는 것만 판단하고, 나머지 상고이유에 대한 판단을 생략한 채 파기환송했다(s11). 이 사건 재산의 평가가 적법한지에 대한 결론은 내지 않았다. 또한 구 상속세법 제9조 제4항(임대차계약이 체결된 재산의 평가 특례, 현행 법 제66조)은 규칙으로 옮겨져 있지 않아(rule_gap) 결론이 있었더라도 끌어낼 수 없다. 판결문에는 평가기준일, 재산, 임대료, 과세관청의 평가액 등 이 사건의 사실을 말하는 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조 제4항 제4호" -/
  f1 : w.act = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2001Du10110
