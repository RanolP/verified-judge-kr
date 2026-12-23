import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2012-07-26 선고 2011두10959 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-07-26_2011두10959.md` (sha256 `130dfa8eb60a151d…`).
문장 대장: `docs/inh13/ledger/2011두10959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2011Du10959

namespace I1

/-!
## 쟁점 2011두10959-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "최초로 무상대부를 한 때를 기준으로 결정하여야 한다고 판단한 것은 법 제41조의4 제1항 소정의 금전의 무상대부 또는 낮은 이자율에 의한 대부에 있어 그 이익의 증여시기 등에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 금전 무상대부 이익의 합산기간을 각 증여시기 기준으로 보아야 한다는 법리만 밝히고, 최초 대부일을 기준으로 본 원심을 파기환송했다. 이 사건 대부일·상속개시일·수증자에 관한 인정사실 문장이 판결문에 없고, 어느 이익이 5년 이내 증여로 가산되는지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제13조 제1항 제2호" -/
  f1 : w.lawBefore = some 8828

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2011Du10959
