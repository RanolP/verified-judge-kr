import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 부산고등법원 2009-02-03 선고 2007나4288 (손해배상(기) 등)

원문: precedent-kr `민사/대법원/부산고등법원_2009-02-03_2007나4288.md` (sha256 `91e654aa7f3c9c79…`).
문장 대장: `docs/tort766/ledger/2007나4288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2007Na4288

namespace I3

/-!
## 쟁점 2007나4288-3 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s203] 원문: "원고 등의 이 사건 손해배상채권은 소 제기 이전에 이미 소멸시효가 완성되었다고 볼 수밖에 없다"

**미증명** (other): 이 고등법원 판결은 상고심 2009다22549(2012. 5. 24.)가 파기했다. 대법원은 피고가 시효 완성을 주장해 이행을 거절하는 것이 현저히 부당하여 권리남용으로 허용될 수 없다고 했으므로, 시효로 소멸했고 권리남용이 아니라는 이 판결의 결론은 유지되지 않은 것이다. 파기된 판단(신뢰를 준 것이 아니라는 s207)을 전제로 받아 증명하던 것을 내렸다. 시효기간이 지났다는 본문 요건만 부분 증명으로 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s203] 원문: "원고들이 주장하는 이 사건 불법행위가 있은 날로부터는 물론" -/
  f1 : w.basis = .tort
  /-- [s100] 원문: "2000. 5. 1. 대한민국 법원에 이 사건 소송을 제기하였다" -/
  f2 : w.claimDate = some 20000501
  /-- [s148] 원문: "피고는 일본법에 의하여 설립된 일본 법인으로서" -/
  f3 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s203] 원문: "원고들이 주장하는 이 사건 불법행위가 있은 날로부터는 물론, 피고의 주장과 같이 그 이후 대한민국과 일본국의 국교가 정상화된 1965. 6. 22.로부터 기산하더라도" -/
  a1 : ∃ t, w.tortOn t ∧ t ≤ 19650622

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LongLapsed w := by
  obtain ⟨t, ht, hle⟩ := ha.a1
  exact long_lapsed_of_ten w t 20000501 hf.f1 ht hf.f2 (addYears_lt_of_le hle (by decide))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20000501
    tortOn := fun d => d = 19650622 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19650622, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2007Na4288
