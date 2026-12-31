import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2003-12-12 선고 2002두9995 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-12_2002두9995.md` (sha256 `f9a37dce0f229cd6…`).
문장 대장: `docs/cit52/ledger/2002두9995.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du9995

namespace I1

/-!
## 쟁점 2002두9995-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s16] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m4] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s16] 원문: "원고는 태평양패션의 모(母)회사로서" -/
  f3 : ∃ r b d, Tie.investee r b d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고와 특수관계에 있는 주식회사 태평양패션" -/
  a1 : Related w
  /-- [s16] 원문: "시행령 제46조 제2항 제9호 소정의 이익 분여가 있었다고 볼 수 없을" -/
  a2 : ¬ w.benefitConferred
  /-- [s16] 원문: "경제적 합리성이 결여된 비정상적인 행위로서 부당행위계산 부인의 대상에 해당한다고 보기도 어렵다" -/
  a3 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have _ := hf
  intro d
  exact ha.a3 d.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    tiesFromTaxpayer := [.investee (some 300)]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨some 300, 0, false, by simp [model, World.base]⟩⟩, ⟨Or.inl ⟨.investee (some 300), by simp [model, World.base], by simp [TieQualifies, Investee30, decreeHas, model, World.base]⟩, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2002Du9995
