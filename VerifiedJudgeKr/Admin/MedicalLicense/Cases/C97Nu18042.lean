import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1998-02-13 선고 97누18042 (의사면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-02-13_97누18042.md` (sha256 `17b89d3d283f22b8…`).
문장 대장: `docs/med66/ledger/97누18042.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C97Nu18042

namespace I1

/-!
## 쟁점 97누18042-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s13] 원문: "처분사유 없이 이루어진 것으로서 위법하다고 판단한 것은 법 제52조 제1항 제1호, 제8조 제1항 제5호에 관한 법리를 오해한 위법이 있다"

**미증명** (no_facts): 판결문에 처분일과 형의 확정일이 없다. MayRevoke는 2000. 1. 12. 전의 처분이고 그 전에 형이 확정되었다는 사실을 요구한다. 집행유예가 금고 이상의 형의 선고에 들어간다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고에게 선고된 이 사건 집행유예의 형" -/
  f1 : w.sentence = some .suspended
  /-- [s13] 원문: "이를 이유로 한 피고의 이 사건 면허취소처분" -/
  f2 : ∃ d, w.dispDate = some d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ImprisonmentGiven w := by
  have _ := hf.f2
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19970101
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C97Nu18042
