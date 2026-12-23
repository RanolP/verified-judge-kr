import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2026-01-29 선고 2024다203655 (구상금[학교안전공제회가 수급권자에게 공제급여 등을 지급한 후 대위취득한 수급권자의 학교안전사고를 일으킨 자 등에 대한 손해배상청구권의 소멸시효 등이 문제 된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-01-29_2024다203655.md` (sha256 `0e5afaea84f5a68c…`).
문장 대장: `docs/tort766/ledger/2024다203655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2024Da203655

namespace I1

/-!
## 쟁점 2024다203655-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s24] 원문: "원고가 대위하는 소외 2의 피고에 대한 보험금직접청구권이 이 사건 소제기 전에 이미 시효 완성으로 소멸하였을 가능성이 있다"

**미증명** (court_undetermined): 대법원은 학교안전공제회가 취득하는 권리가 수급권자의 보험금직접청구권(대위취득)이어서 민법 제766조 제1항의 3년 시효가 적용된다는 법리를 밝히고 '시효 완성으로 소멸하였을 가능성이 있다'고만 한 뒤 파기환송했다(s24, s26). 시효 완성 여부의 결론은 내지 않았다. 또 이 청구권은 상법 제724조 제2항의 보험금직접청구권을 대위취득한 것인데 Basis에 이를 옮길 값이 없어 w.basis를 옮기지 않았다(보험자대위·직접청구권은 규칙이 다루지 않는다, rules_notes).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 소는 소외 2가 손해 및 가해자를 안 날로 볼 수 있는 이 사건 사고일로부터 3년이 지난 후인 2021. 7. 16. 제기되었으므로" -/
  f1 : w.claimDate = some 20210716

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "소외 2가 손해 및 가해자를 안 날로 볼 수 있는 이 사건 사고일" -/
  a1 : w.knewOn 20150324

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ k c, w.knewOn k ∧ w.claimDate = some c ∧ addYears k 3 < c := by
  exact ⟨20150324, 20210716, ha.a1, hf.f1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20210716
    knewOn := fun d => d = 20150324 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2024Da203655
