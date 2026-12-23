import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1996-11-29 선고 95누15285 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-11-29_95누15285.md` (sha256 `0549a14de0eab63f…`).
문장 대장: `docs/inh13/ledger/95누15285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C95Nu15285

namespace I1

/-!
## 쟁점 95누15285-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심판결에는 심리를 다하지 아니하거나 상속세 과세가액 산입에 관한 법리를 오해한 위법이 있다 할 것이고"

**미증명** (court_undetermined): 대법원은 피상속인과 회사 사이의 재산출연 원인관계가 밝혀지기 전에는 용도가 객관적으로 명백하다고 단정할 수 없다며 심리미진으로 파기환송했다(s8·s9). 용도가 명백한지, 산입할 재산이 있는지는 환송 후 심리에 맡겼다. 상속개시일과 1년 이내 금액 합계를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것) 제7조의2" -/
  f1 : w.lawBefore = some 4283
  /-- [s7] 원문: "1990. 3. 15. 중소기업은행 ○○지점으로부터 인출한 것으로 되어 있는 정기예금" -/
  f2 : w.actTiming = .on 19900315

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Old0 w := by
  simp [Old0, verIn, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283
    actTiming := .on 19900315 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C95Nu15285
