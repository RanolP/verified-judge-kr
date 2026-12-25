import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2007-03-30 선고 2006두10177 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-03-30_2006두10177.md` (sha256 `c68f49264476c251…`).
문장 대장: `docs/pit94/ledger/2006두10177.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2006Du10177

namespace I1

/-!
## 쟁점 2006두10177-1 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s11] 원문: "원심 판단은 정당하여 수긍이 가고"

**미증명** (no_facts): 원고 쪽 지분율(3% 이상 여부)이나 시가총액을 말하는 인정사실 문장이 없다(s9는 시행령 문언의 인용이다). 협회중개시장 밖에서 양도했다는 문장도 없어 대주주 양도분인지 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것) 제94조" -/
  f1 : w.lawBefore = some 6292
  /-- [s14] 원문: "협회중개시장 등록 후에 양도한 이 사건 주식" -/
  f2 : w.asset = some .shares
  /-- [s14] 원문: "협회중개시장 등록 후에 양도한 이 사건 주식" -/
  f3 : w.listing = some .kosdaq

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "구 소득세법 제96조에 위반된다고 볼 수 없을 뿐만 아니라" -/
  a1 : w.decreeValid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6292
    asset := some .shares
    listing := some .kosdaq
    decreeValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2006Du10177
