import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2005-07-14 선고 2003다35635 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2005-07-14_2003다35635.md` (sha256 `199b75d6c8ef05f4…`).
문장 대장: `docs/devcharge5/ledger/2003다35635.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2003Da35635

namespace I1

/-!
## 쟁점 2003다35635-1 — 검증용(사후 검증)

법원의 결론: 부과기간·예정통지 규정을 어겼다는 것만으로 위법하지 않다
[s11] 원문: "3월 이내의 단기간 내에 신속하게 개발부담금을 부과징수하도록 하는 훈시규정으로 봄이 상당하다"

**미증명** (no_facts): 이 사건 처분이 부과 종료 시점부터 3개월을 넘겨 부과됐다고 인정한 구절이 없다(종료 시점과 부과일도 없다). 옛 법률이 적용되어 제15조 제2항의 제척기간이 문제 되지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정되기 전의 것) 제14조" -/
  f1 : w.oldActApplied = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ PeriodBar w := by
  exact no_bar_old w (Or.inl hf.f1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2003Da35635
