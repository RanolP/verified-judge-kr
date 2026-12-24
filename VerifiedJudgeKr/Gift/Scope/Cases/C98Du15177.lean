import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1998-12-22 선고 98두15177 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-22_98두15177.md` (sha256 `94744f85ec20d293…`).
문장 대장: `docs/gift2/ledger/98두15177.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C98Du15177

namespace I1

/-!
## 쟁점 98두15177-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s13] 원문: "재산의 증여사실이 입증된 것으로 인정한 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: separate_property
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 증여세의 부과요건인 재산의 증여사실이 입증된 것으로 인정한 조치는 수긍이 가고" -/
  f1 : w.grounds = [.civil]
  /-- [s13] 원문: "다른 일방이 형식적인 재판절차를 통하여 명의신탁해지를 원인으로 한 소유권이전등기를 경료받았다고 한다면" -/
  f2 : w.spousePropertyMoved

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "제출된 증거만으로는 이러한 명의신탁관계를 인정하기에 부족하다" -/
  a1 : ¬ w.presumptionRebutted

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w := by
  refine ⟨.civil, by simp [hf.f1], ?_⟩
  exact Or.inr (Or.inr ⟨hf.f2, ha.a1⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.civil], spousePropertyMoved := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C98Du15177
