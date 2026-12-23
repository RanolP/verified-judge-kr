import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2015-05-28 선고 2013도10958 (교통사고처리특례법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2015-05-28_2013도10958.md` (sha256 `701e653e6a59b28d…`).
문장 대장: `docs/traffic3/ledger/2013도10958.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2013Do10958

namespace I1

/-!
## 쟁점 2013도10958-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교통사고처리특례법 제3조 제1항, 제2항 단서 제1호 및 도로교통법 제151조에 해당한다는 공소사실" -/
  f1 : w.raised = some [.clause .signal]
  /-- [s13] 원문: "피해자로 하여금 약 2주간의 치료를 요하는 경추의 염좌 및 긴장 등의 상해를 입히고" -/
  f2 : w.charge = .injury
  /-- [s13] 원문: "신호위반 사실을 인정할 증거가 없다고 판단한 다음" -/
  f3 : w.ranRed = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "신호위반 사실을 인정할 증거가 없다고 판단한 다음" -/
  a1 : ¬ w.signalViolated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  cases hm.2.1 with
  | inl h => exact ha.a1 h
  | inr h => simp [hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2013Do10958
