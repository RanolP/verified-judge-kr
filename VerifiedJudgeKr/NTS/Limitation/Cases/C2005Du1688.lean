import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2006-02-09 선고 2005두1688 (납세고지처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-02-09_2005두1688.md` (sha256 `4075ca5bff3cc719…`).
문장 대장: `docs/nts26/ledger/2005두1688.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2005Du1688

namespace I1

/-!
## 쟁점 2005두1688-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s14] 원문: "위와 같은 사정들은 모두 상속세 부과제척기간의 연장사유가 될 수 없다고 판단한 것은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 이 판결문에는 상속세 신고기한(기산일)과 5차·6차 처분일을 말하는 구절이 없다(옛 추출의 날짜는 환송판결 2002두9971에서 가져온 것이다). 신고서를 기한 안에 냈다는 구절도 없다(‘신고를 하였다’고만 한다). 그래서 기산일·기간·처분일의 대소를 끌어낼 수 없다. 열거된 허위신고·신고누락이 없다는 판단만 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고들이 부담하여야 할 고유의 상속세액이 각 증가하였기 때문에" -/
  f1 : w.tax = .inheritance
  /-- [s10] 원문: "원고들이 부담하여야 할 고유의 상속세액이 각 증가하였기 때문에" -/
  f2 : w.liable = .taxpayer
  /-- [s14] 원문: "적법한 상속인이 아닌 자를 상속인에 포함하여 신고를 하였다는 사정" -/
  f3 : .other ∈ w.flaws

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "시행령 제12조의2가 규정하고 있는 ‘허위신고 또는 신고누락’의 유형에 해당하지 아니하고, 또 증여받은 재산을 일부 신고누락하였다는 사정은 이 사건 5차 및 6차 처분과 직접 관련된 증액경정사유가 아니므로" -/
  a1 : ∀ d, ¬ ListedFlaw w d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    flaws := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by simp [model, World.base]⟩, ⟨fun d => by simp [ListedFlaw, model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두1688-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s17] 원문: "원고들에게 추가로 상속세를 부과하는 처분을 할 수는 없다고 판단한 것은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 제1항 기간이 지난 뒤의 처분이라는 점(Expired w)을 끌어낼 신고기한(기산일)과 처분일의 날짜가 이 판결문에 없다. 판결을 받은 자가 아니어서 쟁송 특례를 쓸 수 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "취소의 대상이 된 과세처분의 효력이 미치지 아니하는 원고들" -/
  f1 : w.rulingParty = false
  /-- [s17] 원문: "소외인에 대한 상속세부과처분을 취소하는 판결이 확정되었다고 하더라도" -/
  f2 : w.rulingGranted = true
  /-- [s17] 원문: "소외인에 대한 상속세부과처분을 취소하는 판결이 확정되었다고 하더라도" -/
  f3 : ∃ r, w.rulingFinal = some r
  /-- [s17] 원문: "원고들에게 추가로 상속세를 부과하는 처분" -/
  f4 : w.tax = .inheritance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ RulingSpecial w := by
  exact not_rulingSpecial_of_not_party w hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    rulingGranted := true
    rulingFinal := some 20000101 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨20000101, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2005Du1688
