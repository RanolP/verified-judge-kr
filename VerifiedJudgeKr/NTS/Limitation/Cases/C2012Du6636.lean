import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2012-10-11 선고 2012두6636 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-11_2012두6636.md` (sha256 `8316f2b42a6dc35d…`).
문장 대장: `docs/nts26/ledger/2012두6636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2012Du6636

namespace I1

/-!
## 쟁점 2012두6636-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s11] 원문: "원심의 이러한 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 제1항 기간이 지났다는 점(Expired w)을 끌어낼 날짜가 판결문에 없다. 2002년 귀속 종합소득세의 신고기한(기산일)과 이 사건 처분일을 말하는 구절이 없고, 원심이 '부과제척기간인 5년이 도과한 후에 이루어진 것'이라고 한 판단(s10)은 결론 자체여서 전제로 받을 수 없다. 신고 여부·부정행위에 관한 구절도 없다. 쟁송 대상과 과세기간이 달라 쟁송 특례를 쓸 수 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2002년 귀속 종합소득세를 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .income
  /-- [s9] 원문: "2002년 귀속 종합소득세를 부과하는 이 사건 처분" -/
  f2 : w.levy = .principal
  /-- [s9] 원문: "그 판결은 그 무렵 그대로 확정된 사실" -/
  f3 : ∃ r, w.rulingFinal = some r
  /-- [s9] 원문: "당초 처분을 취소하는 판결을 선고하였고" -/
  f4 : w.rulingGranted = true
  /-- [s9] 원문: "원고가 동작세무서장을 상대로" -/
  f5 : w.rulingParty = true
  /-- [s9] 원문: "2000년 귀속 종합소득세 부과처분의 취소를 구하는 행정소송을 제기한 사실" -/
  f6 : w.rulingSamePeriod = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ RulingSpecial w := by
  have _ := hf.f1
  exact not_rulingSpecial_of_other_period w hf.f6

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rulingFinal := some 20081201
    rulingGranted := true
    rulingParty := true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨_, rfl⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2012Du6636
