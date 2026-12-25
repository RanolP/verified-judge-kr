import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2013-12-26 선고 2011두20369 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두20369.md` (sha256 `52dc9a02abe08cc7…`).
문장 대장: `docs/cit41/ledger/2011두20369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2011Du20369

namespace I1

/-!
## 쟁점 2011두20369-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s11] 원문: "피고의 주장을 배척한 것은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 처분이 어떤 측정치를 썼는지 인정한 문장이 없다. s11의 "원고 주식의 시가에 의하여"는 원심이 배척한 피고의 주장이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "포괄적 주식교환을 통하여 취득한 이 사건 포합주식" -/
  f1 : w.method = .exchange

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : basis w = some .marketValue := by
  simp [basis, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2011Du20369
