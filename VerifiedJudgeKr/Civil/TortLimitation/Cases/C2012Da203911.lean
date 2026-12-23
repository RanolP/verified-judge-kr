import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-25 선고 2012다203911 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-07-25_2012다203911.md` (sha256 `23fa3bce2fbc3884…`).
문장 대장: `docs/tort766/ledger/2012다203911.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da203911

namespace I2

/-!
## 쟁점 2012다203911-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "피고가 원고들에 대하여 소멸시효의 완성을 주장하는 것은 신의성실의 원칙에 반하는 권리남용에 해당하여 허용할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고 산하 정리위원회도 망인을 희생자로 확인하는 진실규명결정을 한 사실" -/
  f1 : w.debtor = .state
  /-- [s24] 원문: "이 사건 진실규명결정일부터 약 2년 7개월이 지난 시점에서 비로소 원고들이 피고를 상대로 개별적으로 손해배상청구의 소를 제기하게 되었음" -/
  f2 : ∃ d c, w.truthFindingDate = some d ∧ w.claimDate = some c ∧ c ≤ addYears d 3

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "피고가 입법을 통하여 망인의 명예회복과 피해보상 등을 위한 적절한 조치를 취하리라고 원고들이 기대할 만한 특수한 사정이 있었고" -/
  a1 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨d, c, hd, hc, h⟩ := hf.f2
  exact Or.inr (Or.inr ⟨d, c, relief_of_truth_finding w d hf.f1 hd, hc, .special ha.a1 h⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20090601
    claimDate := some 20120101
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨20090601, 20120101, rfl, rfl, by decide⟩⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da203911
