import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 부산고등법원(울산) 2023-06-29 선고 2022누10838 (학교용지부담금부과처분취소)

원문: precedent-kr `일반행정/하급심/부산고등법원(울산)_2023-06-29_2022누10838.md` (sha256 `ea50403abc1731c0…`).
문장 대장: `docs/devcharge5/ledger/2022누10838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2022Nu10838

namespace I1

/-!
## 쟁점 2022누10838-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 있다(또는 다툰 요건을 갖췄다)
[s43] 원문: "원고는 이 사건 사업의 시행자로서 학교용지부담금을 납부할 의무가 있고"

**미증명** (no_facts): 사업계획승인일과 분양공고 승인일이 이 판결문에 없고(제1심판결 이유를 인용), 기부채납 여부를 말한 구절도 없다. 다툰 요건인 학교 신설·증축 필요성의 현실적 발생과 재량권 일탈·남용은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "주택법 제11조에 따라 설립된 지역주택조합인 원고가" -/
  f1 : w.schoolAct = some .original
  /-- [s38] 원문: "공동주택 384세대를 신축하여" -/
  f2 : w.households = some 384
  /-- [s38] 원문: "이를 원고의 조합원들과 비조합원인 사람들에게 분양하는 주택건설사업" -/
  f3 : w.schoolPayer = some .seller

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "학교용지법 제5조 제1항 단서 각호에는 해당하지 않는다" -/
  a1 : ¬ ExcludedUnits w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ExcludedUnits w ∧ w.schoolPayer = some .seller ∧ ∃ n, w.households = some n ∧ 300 ≤ n := by
  exact ⟨ha.a1, hf.f3, 384, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original
    households := some 384
    schoolPayer := some .seller }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ExcludedUnits, NoIncreaseRenewal]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2022Nu10838
