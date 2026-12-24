import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2002-11-08 선고 2001두4849 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-08_2001두4849.md` (sha256 `35f66a99c29060fd…`).
문장 대장: `docs/vat3/ledger/2001두4849.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2001Du4849

namespace I1

/-!
## 쟁점 2001두4849-1 — 보정용

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 원고가 임대차계약으로 식당을 빌려 급식하고 식대 대부분을 가진 사실에서 사업형태·계속성·독립성을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "구내식당을 임차한 다음, 상당한 대가를 받고 급식을 제공하였던 점" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "독립된 사업형태를 갖추고" -/
  a1 : w.bizForm
  /-- [s8] 원문: "계속적으로 급식을 제공한 점" -/
  a2 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    bizForm := True
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2001Du4849
