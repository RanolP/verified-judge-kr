import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-11 선고 2012다204747 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-07-11_2012다204747.md` (sha256 `4971b688f1f6913c…`).
문장 대장: `docs/tort766/ledger/2012다204747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da204747

namespace I2

/-!
## 쟁점 2012다204747-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s17] 원문: "피고가 소멸시효의 완성을 주장하는 것은 신의성실의 원칙에 반하는 권리남용에 해당하여 허용될 수 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 산하 정리위원회도 2010. 6. 29. 망인들을 영암군 민간인 희생사건의 희생자로 확인하는 진실규명결정을 내린 사실" -/
  f1 : w.truthFindingDate = some 20100629
  /-- [s16] 원문: "피고 산하 정리위원회" -/
  f2 : w.debtor = .state
  /-- [s16] 원문: "이 사건 진실규명결정일부터 약 1년 10개월이 지난 시점에서 비로소 원고들이 피고를 상대로 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : ∃ c, w.claimDate = some c ∧ 20100629 < c ∧ c ≤ 20130629

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "피고가 입법을 통하여 망인들의 명예회복과 피해보상 등을 위한 적절한 조치를 취하리라고 원고들이 기대할 만한 사정이 있었음에도 피고가 아무런 적극적 조치를 취하지 아니하자" -/
  a1 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc, h1, h2⟩ := hf.f3
  refine Or.inr (Or.inr ⟨20100629, c, relief_of_truth_finding w _ hf.f2 hf.f1, hc, ?_⟩)
  exact .special ha.a1 h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20100629
    claimDate := some 20120429
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨20120429, by simp [model, World.base], by decide, by decide⟩
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da204747
