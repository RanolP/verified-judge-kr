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

이 판결이 스스로 세운 법리로 증명함: hansen_decision
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "한센인피해사건 피해자 결정일로부터 3년이 경과하기 전에 이 사건 소를 제기한 원고들" -/
  f1 : ∃ d c, w.hansenDecidedOn = some d ∧ w.claimDate = some c ∧ c ≤ addYears d 3
  /-- [s14] 원문: "피고도 1954년에 전염병예방법을 제정하면서" -/
  f2 : w.debtor = .state
  /-- [s44] 원문: "피고가 아무런 적극적 조치를 취하지 아니하자" -/
  f3 : w.noRedress = true

theorem holding (w : World) (hf : Findings w) : DefenseBarred w := by
  obtain ⟨d, c, hd, hc, hle⟩ := hf.f1
  exact Or.inr (Or.inr ⟨d, c, relief_of_ruled (.hansen hf.f2 hd), hc, .hansenRedress hd hf.f3 hle⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20130624
    hansenDecidedOn := some 20100624
    noRedress := true }

theorem consistent : Findings model := by
  exact ⟨⟨20100624, 20130624, rfl, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2014Da230535
