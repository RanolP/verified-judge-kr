import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-07-28 선고 2008두21614 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2008두21614.md` (sha256 `1da4a3ec47c20818…`).
문장 대장: `docs/cit41/ledger/2008두21614.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du21614

namespace I1

/-!
## 쟁점 2008두21614-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "심리·판단하였어야 함에도"

**미증명** (court_undetermined): 비씨아이를 제외한 양도인들과의 약정가격이 객관적 교환가치를 반영한 시가인지 원심이 심리하지 않았다고 하여 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이들을 9.75 : 1 비율로 교환하고" -/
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

end VJK.CIT.AssetCost.Cases.C2008Du21614
