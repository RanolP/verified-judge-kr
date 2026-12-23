import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-11-27 선고 90누5504 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-27_90누5504.md` (sha256 `907ebb64b4207117…`).
문장 대장: `docs/cit52/ledger/90누5504.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C90Nu5504

namespace I1

/-!
## 쟁점 90누5504-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "원심은 피고의 위와 같은 주장에 대하여는 판단하지 아니한 채"

**미증명** (court_undetermined): 대법원은 원심이 부당행위계산이라는 피고 주장을 판단하지 않았다는 이유로 파기환송했다. '조세의 부담을 부당하게 회피하거나 감경시킬 의도로 기부된 것으로 보기에 어렵지 않다'고 했을 뿐 부인 여부의 결론을 내지 않았다. 경우회가 98퍼센트 이상 대주주라는 점도 기록에서 '엿볼 수 있'다고만 하여 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "법인세법(1988.12.26. 법률 제4020호로 개정되기 전의것" -/
  f1 : w.lawBefore = some 4020
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "불우경우돕기성금 또는 경우회활성화기금의 명목으로 치안본부장에게 기탁하고" -/
  f3 : w.form = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4020
    decreeBefore := none
    form := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C90Nu5504
