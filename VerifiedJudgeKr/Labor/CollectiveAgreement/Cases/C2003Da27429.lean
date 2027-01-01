import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2005-03-11 선고 2003다27429 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_2005-03-11_2003다27429.md` (sha256 `46acf02f40edce3f…`).
문장 대장: `docs/cba32/ledger/2003다27429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2003Da27429

namespace I1

/-!
## 쟁점 2003다27429-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s25] 원문: "위 부속합의서는 단체협약으로서 유효하게 성립한 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: cba_def, council_agreement, name_sign
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고 회사 노동조합이 1997. 12. 24. 피고 회사와 사이에 한" -/
  f1 : w.concludedOn = some 19971224
  /-- [s16] 원문: "3개 조문으로 된 단협 보충협약 부속합의서(이하 ‘이 사건 부속합의서’라 한다)를 작성하고" -/
  f2 : w.written = some true
  /-- [s22] 원문: "피고 회사 대표이사와 노동조합의 대표자가" -/
  f5 : w.unionSigner = some .representative
  /-- [s22] 원문: "피고 회사 대표이사와 노동조합의 대표자가" -/
  f6 : w.employerSigner = some .representative
  /-- [s22] 원문: "로 기명되어 있는 옆에 각 서명을 한 사실" -/
  f3 : w.unionSign = some .nameSign
  /-- [s22] 원문: "로 기명되어 있는 옆에 각 서명을 한 사실" -/
  f4 : w.employerSign = some .nameSign
  /-- [s22] 원문: "단체협약사항도 노사협의회의 협의사항으로 되어 있으며, 실제 관행적으로 노사협의회에서 단체협약사항도 협의하여 온 사실, 이 사건 부속합의서는" -/
  f7 : w.forum = some .council
  /-- [s22] 원문: "보충협약 제46조에서 규정하고 있는 평균임금을 보수규정상의 퇴직금산정기준임금으로 명확히 하여" -/
  f8 : w.clause = some .severance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "이를 단체협약으로 할 의사로 문서로 작성하여 서명한 것으로서" -/
  a1 : w.asCba = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : IsCba w := by
  exact ⟨⟨_, hf.f8⟩, ⟨hf.f2, ⟨_, hf.f3, by simp [SignOk]⟩, ⟨_, hf.f4, by simp [SignOk]⟩, ⟨_, hf.f5, Or.inl rfl⟩, ⟨_, hf.f6, Or.inl rfl⟩⟩, Or.inr ⟨hf.f7, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19971224
    written := some true
    unionSign := some .nameSign
    employerSign := some .nameSign
    unionSigner := some .representative
    employerSigner := some .representative
    forum := some .council
    clause := some .severance
    asCba := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2003Da27429
