import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-07-29 선고 2016다259363 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-07-29_2016다259363.md` (sha256 `7ded6b2567e8ed35…`).
문장 대장: `docs/tort766/ledger/2016다259363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2016Da259363

namespace I2

/-!
## 쟁점 2016다259363-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s31] 원문: "원고 및 선정자들의 손해배상청구권에 대해서는 민법 제766조 제2항이나 구 예산회계법 제71조 제2항에 따른 장기소멸시효가 적용되지 않고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "이 사건 위헌결정이 선고되기 전에 원고의 소가 법원에 계속 중이었으므로" -/
  f1 : w.pendingAtUnconst = true
  /-- [s31] 원문: "공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구" -/
  f2 : w.basis = .tort
  /-- [s31] 원문: "공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구" -/
  f3 : w.debtor ≠ .privateParty
  /-- [s29] 원문: "위 판결은 2012. 6. 8. 그대로 확정되었다" -/
  f4 : w.acquittalFinalDate = some 20120608

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고 및 선정자들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건ㆍ조작의혹사건에서 공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, Or.inl hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    pendingAtUnconst := true
    acquittalFinalDate := some 20120608
    pastHistory34 := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2016Da259363
