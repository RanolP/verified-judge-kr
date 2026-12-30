import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1993-07-13 선고 93도1341 (특정경제범죄가중처벌등에관한법률위반(사기),부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1993-07-13_93도1341.md` (sha256 `8147c08c41141130…`).
문장 대장: `docs/agg3/ledger/93도1341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C93Do1341

namespace I1

/-!
## 쟁점 93도1341-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s14] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호를 적용하여 처단한 조처도 정당하고"

**미증명** (no_facts): 범행일도, 적용 법률이 '개정되기 전의 것'이라는 표기도 판결문에 없어 적용할 시행본(Applies)을 정할 수 없다. 액수도 '12억원이 넘는다'는 하한만 있어 행위별 액수나 합계(AmountIs)를 적을 수 없고, 그 액수는 공범이 취득한 몫을 합산하는지를 다툰 결과이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s12] 원문: "상습사기의 범행" -/
  f2 : w.base = some .habitual
  /-- [s5] 원문: "1993.4.21. 선고" -/
  f3 : w.lowerOn = some 19930421

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "상습사기의 범행을 충분히 인정할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ Merged w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    lowerOn := some 19930421
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C93Do1341
