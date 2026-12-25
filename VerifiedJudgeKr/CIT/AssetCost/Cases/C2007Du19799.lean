import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2010-06-10 선고 2007두19799 (법인세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-06-10_2007두19799.md` (sha256 `9b0a183dd37784db…`).
문장 대장: `docs/cit41/ledger/2007두19799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2007Du19799

namespace I1

/-!
## 쟁점 2007두19799-1 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s12] 원문: "원심이 조합원분 아파트의"

**미증명** (rule_gap): 다툼은 지분제 재건축조합에 일반 분양 소득이 생겨 귀속·분배되는가다. 원가 측정치(장부상 출자가액)는 다투지 않아, 이를 증명해도 다툼을 가르지 못한다. 조합의 소득 귀속·분배를 정하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "조합원들로부터 출자받은 이 사건 토지" -/
  f1 : w.method = .contributedAsset
  /-- [s11] 원문: "장부가액 중 일반 분양분 토지 지분에 해당하는 가액과 공사비 등을 공제" -/
  f2 : w.officeBasis = some .bookedContribution
  /-- [m3] 원문: "구 법인세법 시행령(2008. 2. 29. 대통령령 제20720호로 개정되기 전의 것) 제72조 제1항 제3호" -/
  f3 : w.era = some .r1999

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "법인세법상 시가의 범위 내에 있으므로" -/
  a1 : w.bookAboveMarket = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : basis w = some .bookedContribution := by
  simp [basis, hf.f1, hf.f3, ha.a1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .contributedAsset
    officeBasis := some .bookedContribution
    era := some .r1999
    bookAboveMarket := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2007Du19799
