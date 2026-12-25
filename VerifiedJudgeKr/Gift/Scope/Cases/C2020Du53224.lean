import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2024-04-12 선고 2020두53224 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2020두53224.md` (sha256 `920aed2c233f7741…`).
문장 대장: `docs/gift2/ledger/2020두53224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2020Du53224

namespace I1

/-!
## 쟁점 2020두53224-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s30] 원문: "제4조 제1항 제6호를 근거로 증여세를 과세할 수 없다"

이 판결이 스스로 세운 법리로 증명함: limit_cb_unrelated
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제4조 제1항 제6호, 제4호 및 제40조 제1항 제2호 (다)목에 따라" -/
  f1 : w.grounds = [.similar, .cbOutsider]
  /-- [s9] 원문: "분리형 신주인수권부사채를 발행하였고" -/
  f2 : w.deal = .convertibleBond
  /-- [s9] 원문: "원고는 각각 그중 70억 원, 160억 원, 70억 원, 50억 원 상당의 신주인수권부사채를 인수하였다" -/
  f3 : w.directFromIssuer
  /-- [s10] 원문: "소외 1은 ○○○의 사내이사이자 최대주주" -/
  f5 : ¬ w.isMajorShareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "발행 법인 최대주주의 특수관계인이 아닌 자가" -/
  a1 : ¬ w.relatedToMajor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  refine Or.inr (Or.inr ⟨by simp [hf.f1], ?_⟩)
  intro g hg h
  simp [hf.f1] at hg
  rcases hg with rfl | rfl
  · exact h.2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f2, hf.f5, ha.a1, hf.f3⟩))))
  · exact ha.a1 h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.similar, .cbOutsider], deal := .convertibleBond, directFromIssuer := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2020Du53224
