import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1992-11-10 선고 92도859 (노동쟁의조정법위반)

원문: precedent-kr `형사/대법원/대법원_1992-11-10_92도859.md` (sha256 `5704eaebb56e2267…`).
문장 대장: `docs/cba32/ledger/92도859.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C92Do859

namespace I1

/-!
## 쟁점 92도859-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s14] 원문: "원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 다툰 점은 적법한 쟁의행위 도중 새 쟁의사항(해고·전직 철회)이 부가되면 다시 신고하고 냉각기간을 거쳐야 하는지이다. 규칙은 쟁의사항의 부가를 다루지 않는다. 처음 쟁의의 냉각기간 준수(f1)를 부가된 사항의 준수로 읽어 MediationDone을 세우면 다툰 점을 건너뛴다. 처음 쟁의행위를 시작한 날과 찬반투표도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "노동쟁의발생신고를 하고 냉각기간을 거쳐 적법한 쟁의행위를 하여오던 중" -/
  f1 : w.coolingMet = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    coolingMet := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C92Do859
