import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2005-02-25 선고 2004두11459 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-02-25_2004두11459.md` (sha256 `c2ca64f076409771…`).
문장 대장: `docs/nts26/ledger/2004두11459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2004Du11459

namespace I1

/-!
## 쟁점 2004두11459-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 제1항 기간이 지났다는 점(Expired w)을 끌어낼 구절이 없다. 양도일·신고기한(기산일)을 적은 구절이 없고, '제척기간이 도과된 후에 이루어진'이라는 원심 판단은 결론 자체다. 1989. 12. 30. 개정 전 법이 적용된 사안이어서 기산일이 1985. 1. 1. 전이면 규칙도 없다. 청구기각 판결이고 판결에 따른 처분이 아니어서 쟁송 특례가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 양도소득세 및 방위세 부과처분" -/
  f1 : w.tax = .income
  /-- [s10] 원문: "2001. 12. 10.에 이 사건 처분을 한 것인데" -/
  f2 : w.assessed = 20011210
  /-- [s10] 원문: "대전고등법원 96구2680호 양도소득세등부과처분취소소송에 대한 판결이 2001. 6. 15.에 확정되었음" -/
  f3 : w.rulingFinal = some 20010615
  /-- [s10] 원문: "위 확정판결은 원고의 청구를 기각하는 판결이어서" -/
  f4 : w.rulingGranted = false
  /-- [s10] 원문: "원고가 대전세무서장을 상대로 제기한 대전고등법원 96구2680호 양도소득세등부과처분취소소송" -/
  f5 : w.rulingParty = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 법조항 소정의 '당해 판결 등에 따라 필요한 처분'에 해당하지 아니하고" -/
  a1 : ¬ w.followsRuling

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ RulingSpecial w := by
  have _ := ha.a1
  exact not_rulingSpecial_of_dismissed w hf.f4

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := 20011210
    rulingFinal := some 20010615
    rulingParty := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2004Du11459
