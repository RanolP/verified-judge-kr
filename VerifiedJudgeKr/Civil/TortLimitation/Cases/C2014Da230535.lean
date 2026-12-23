import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2017-02-15 선고 2014다230535 (손해배상(기)(한센병 환자의 국가배상청구 사건))

원문: precedent-kr `민사/대법원/대법원_2017-02-15_2014다230535.md` (sha256 `f7d5691504261aef…`).
문장 대장: `docs/tort766/ledger/2014다230535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2014Da230535

namespace I2

/-!
## 쟁점 2014다230535-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s45] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "이 사건 소를 제기한 원고들" -/
  f1 : ∃ c, w.claimDate = some c
  /-- [s14] 원문: "피고도 1954년에 전염병예방법을 제정하면서" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "한센인피해사건법에 의한 피해자 결정을 받은 원고들에게는 그 결정 시까지 객관적으로 권리를 행사할 수 없는 장애사유가 있었다고 판단한 다음" -/
  a1 : ∃ d, w.barLiftedOn d
  /-- [s44] 원문: "원고들이 피고의 입법적 조치를 통한 피해보상 등을 기대하였으나 피고가 아무런 적극적 조치를 취하지 아니하자 비로소 피고를 상대로 개별적으로 손해배상청구 소송을 제기하기에 이른 것으로 보이는 특수한 사정이 있으므로" -/
  a2 : w.specialDelay
  /-- [s44] 원문: "한센인피해사건 피해자 결정일로부터 3년이 경과하기 전에 이 사건 소를 제기한 원고들" -/
  a3 : ∀ d c, w.barLiftedOn d → w.claimDate = some c → c ≤ addYears d 3

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc⟩ := hf.f1
  obtain ⟨d, hd⟩ := ha.a1
  exact Or.inr (Or.inr ⟨d, c, Or.inl hd, hc, .special ha.a2 (ha.a3 d c hd hc)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20130624
    barLiftedOn := fun d => d = 20100624
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · exact ⟨20130624, by simp [model, World.base]⟩
  · simp [model, World.base]
  · exact ⟨20100624, by simp [model, World.base]⟩
  · simp [model, World.base]
  · intro d c hd hc
    simp [model, World.base] at hd hc
    subst hd
    subst hc
    decide

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2014Da230535
