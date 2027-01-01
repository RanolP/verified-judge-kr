import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2019-12-24 선고 2019다231625 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-12-24_2019다231625.md` (sha256 `d8315676f6724772…`).
문장 대장: `docs/tort766/ledger/2019다231625.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da231625

namespace I1

/-!
## 쟁점 2019다231625-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s13] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 소멸시효에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: retrial_known, unconst, unconst_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2012. 3. 22. 원고들이 이 사건 소를 제기한" -/
  f1 : w.claimDate = some 20120322
  /-- [s12] 원문: "무죄를 선고한 판시 형사 재심판결이 확정된 2011. 1. 13." -/
  f2 : w.acquittalFinalDate = some 20110113
  /-- [s12] 원문: "원고들이 헌법재판소법 제68조 제2항에 따라 헌법소원심판청구를 한 당해 사건인 이 사건" -/
  f3 : w.unconstPetitioner = true
  /-- [s12] 원문: "원고(재심원고, 이하 ‘원고’라고만 한다) 1에게 불법체포·구금과 위법한 수사·재판 등의 불법행위를 저질렀으므로" -/
  f4 : w.illegalInvestigation = true
  /-- [s12] 원문: "판시 유죄확정판결이 내려진 이 사건" -/
  f5 : w.convicted = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "과거사정리법 제2조 제1항 제4호의 ‘중대한 인권침해사건·조작의혹사건’에 해당하는 공무원의 위법한 직무집행으로 인한 원고들의 손해배상청구권" -/
  a1 : w.pastHistory34

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w ∧ ShortInTime w := by
  refine ⟨⟨Or.inl ha.a1, Or.inr (Or.inl hf.f3)⟩, 20120322, hf.f1, ?_⟩
  exact not_done_of_unknown (n := 20110113) (fun e he => .retrial _ hf.f4 hf.f5 hf.f2 he) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20120322
    acquittalFinalDate := some 20110113
    pastHistory34 := True
    unconstPetitioner := true
    illegalInvestigation := true
    convicted := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da231625
