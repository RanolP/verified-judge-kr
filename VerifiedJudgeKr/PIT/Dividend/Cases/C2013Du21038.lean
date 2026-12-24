import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2015-12-23 선고 2013두21038 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2013두21038.md` (sha256 `e502b2835c9fb101…`).
문장 대장: `docs/pit17/ledger/2013두21038.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2013Du21038

namespace I2

/-!
## 쟁점 2013두21038-2 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s19] 원문: "이를 배당소득으로 볼 수는 없다"

**미증명** (rule_gap): 다툼은 조합 탈퇴 지분계산 소득이 배당(수익분배 성격의 유사 소득 포함)인지인데, 규칙에 그 갈래가 없어 ¬Dividend가 공허하게 성립했다. 갈래를 넣으면 그 부정을 전제로 받아야 해 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "동업관계 탈퇴로 소외인이 2004. 4. 30. 원고에게 그 출자의 반환에 갈음하여" -/
  f1 : w.payer = some .partnershipShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payer := some .partnershipShare }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Dividend.Cases.C2013Du21038
