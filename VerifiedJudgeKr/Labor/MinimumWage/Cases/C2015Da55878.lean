import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2017-12-28 선고 2015다55878 (임금)

원문: precedent-kr `민사/대법원/대법원_2017-12-28_2015다55878.md` (sha256 `cdd0b8e0956549bf…`).
문장 대장: `docs/minwage6/ledger/2015다55878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2015Da55878

namespace I1

/-!
## 쟁점 2015다55878-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s11] 원문: "최저임금의 적용을 위한 비교대상 임금에 산입되지 않는다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "야간근로 또는 일정 시간 이상의 근로를 전제로 지급하는 수당들" -/
  f1 : w.item = some ⟨.overtime, none, none⟩

theorem holding (w : World) (hf : Findings w) : ItemExcluded w := by
  exact ⟨_, hf.f1, Or.inr (Or.inr ⟨Or.inr rfl, rfl, fun e => by cases e <;> rfl⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.overtime, none, none⟩ }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015다55878-2 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s8] 원문: "이 사건 청구가 신의칙에 반하지 않는다고 판단하였다"

**미증명** (other): 순환: 신의칙 위반인지가 다툰 점이고 그 평가를 전제로 받으면 결론을 되풀이한다. 규칙에도 신의칙의 어휘와 목표(claimAllowed)가 없고, 판결문은 판단의 근거가 된 사정을 적지 않았다.
-/

end I2

end VJK.Labor.MinimumWage.Cases.C2015Da55878
