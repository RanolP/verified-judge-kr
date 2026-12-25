import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
문장 대장: `docs/cit41/ledger/2007두18017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2007Du18017

namespace I2

/-!
## 쟁점 2007두18017-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "원고가 취득한 주식의 시가에 대한 심리를 다하지 아니하여"

**미증명** (court_undetermined): 교환 취득 주식의 시가가 얼마인지(액면가액인지 사업부 장부가액인지) 원심이 심리하지 않았다고 하여 파기환송했다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고의 캐치원 사업부 양도 및 이 사건 시네마네트워크 주식 취득을 교환거래로 본 것은 정당" -/
  a1 : w.method = .exchange

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : basis w = some .marketValue := by
  simp [basis, ha.a1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.AssetCost.Cases.C2007Du18017
