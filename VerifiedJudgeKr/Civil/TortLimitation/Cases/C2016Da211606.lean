import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-01-14 선고 2016다211606 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-01-14_2016다211606.md` (sha256 `7756fd3420cda592…`).
문장 대장: `docs/tort766/ledger/2016다211606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2016Da211606

namespace I2

/-!
## 쟁점 2016다211606-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s25] 원문: "원고들의 손해배상청구권에 대해서는 장기소멸시효가 적용되지 않으므로 피고의 소멸시효 항변을 배척한 결론은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 위헌결정 선고 전에 계속된 원고들의 소" -/
  f1 : w.pendingAtUnconst = true
  /-- [s10] 원문: "피고 산하 중앙정보부 소속 수사관들" -/
  f2 : w.debtor = .state
  /-- [s17] 원문: "공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구" -/
  f3 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건ㆍ조작의혹사건에서 공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pendingAtUnconst := true
    pastHistory34 := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2016Da211606
