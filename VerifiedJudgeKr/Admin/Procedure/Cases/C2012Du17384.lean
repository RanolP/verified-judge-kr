import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-04-10 선고 2012두17384 (정보공개거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-04-10_2012두17384.md` (sha256 `51b974520ba51869…`).
문장 대장: `docs/admproc21/ledger/2012두17384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du17384

namespace I1

/-!
## 쟁점 2012두17384-1 — 검증용(사후 검증)

법원의 결론: 문서 방식(제24조) 절차를 어기지 않았다
[s15] 원문: "문서에 의한 통지를 정한 관련 법률을 위반하거나 정보공개법에 따른 정보의 비공개결정의 통지 방법에 관한 법리를 오해하는 등의 위법이 있다고 할 수 없다"

**미증명** (other): 순환: 정보공개법 제2조·제13조 제4항이 행정절차법 제24조를 갈음하는 특별한 규정인지(w.isSpecialLaw)가 바로 다툰 점이다. 처분일, 전자문서로 받는 데 동의했는지, 전자문서로 신청했는지도 판결문에 없어 제24조의 요건으로도 증명할 수 없다. 부분 증명은 특별규정이면 적용이 배제된다는 조건부 명제뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 비공개결정을 통지하면서" -/
  f1 : w.act = .refusal
  /-- [s14] 원문: "위 규정들은 행정절차법 제3조 제1항에서 행정절차법의 적용이 제외되는 것으로 정한 ‘다른 법률’에 특별한 규정이 있는 경우에 해당하므로" -/
  f2 : .specialLaw ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.isSpecialLaw → ¬ Covered w := by
  exact fun h c => c.2.2.2 ⟨hf.f2, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    grounds := [.specialLaw] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2012Du17384
