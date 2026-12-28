import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2023-08-18 선고 2016두51405 (한의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2023-08-18_2016두51405.md` (sha256 `fe7185dadd0c612d…`).
문장 대장: `docs/med66/ledger/2016두51405.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2016Du51405

namespace I1

/-!
## 쟁점 2016두51405-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s11] 원문: "한의사로서 면허된 것 이외의 의료행위에 해당한다고 보기 어렵다고 판단하였다"

**미증명** (vocab_gap): 순환: 뇌파계 사용이 "면허된 것 이외의 의료행위"(beyondLicense)인지가 다툰 점이고 규칙에서는 그 평가 자체로만 받을 수 있다. 진단용 의료기기의 사용 금지 규정, 보건위생상 위해 우려, 한의학적 원리와의 관련을 종합하는 기준(2016도21314 전원합의체)과 그 사실을 담을 어휘가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 한의원에서 이 사건 뇌파계를 파킨슨병, 치매 진단에 사용한 행위" -/
  f1 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2016Du51405
