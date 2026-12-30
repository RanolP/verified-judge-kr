import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2012-07-26 선고 2011두4794 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-07-26_2011두4794.md` (sha256 `c3e29dcd8e3f8f7b…`).
문장 대장: `docs/med66/ledger/2011두4794.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2011Du4794

namespace I1

/-!
## 쟁점 2011두4794-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s7] 원문: "‘작성명의’를 허위로 기재하는 경우도 포함된다고 해석함이 상당하다"

**미증명** (no_facts): 대법원은 제3호가 작성명의를 거짓으로 적은 경우에도 적용된다는 점만 판단하고 파기환송했다. 거짓 진단서(FalseDoc)라는 것은 증명되지만, 그 명의로 내준 것이 원고 자신의 행위(OwnAct)라고 말하는 이 사건 인정사실이 이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "의료법 제66조 제1항 제3호의 적용범위에 관한 법리를 오해한" -/
  f1 : w.ground = some .falseDoc
  /-- [s8] 원문: "다른 의사의 명의로 진단서를 발급한 경우" -/
  f2 : w.docKind = some .certificate
  /-- [s8] 원문: "의사가 직접 환자를 진찰하고서도 단지 자신이 아닌 다른 의사의 명의로 진단서를 발급한 경우" -/
  f3 : w.signerTrue = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FalseDoc w := by
  exact Or.inr (Or.inl ⟨hf.f2, hf.f3⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .falseDoc
    docKind := some .certificate
    signerTrue := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2011Du4794
