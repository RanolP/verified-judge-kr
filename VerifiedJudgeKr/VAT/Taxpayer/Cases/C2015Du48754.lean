import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2017-07-11 선고 2015두48754 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두48754.md` (sha256 `499f3e144e24429c…`).
문장 대장: `docs/vat3/ledger/2015두48754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2015Du48754

namespace I2

/-!
## 쟁점 2015두48754-2 — 검증용(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s34] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여"

**미증명** (rule_gap): 피고는 원고가 사업(부동산임대업)을 하지 않는다는 전제로 경정청구를 거부했다. 임대의 대가관계(용역의 유상 공급)와 지방자치단체 부동산임대업의 면세 제외(구 시행령 제38조 제3호)는 납세의무자 규칙에 없고, 계속·반복성 판단만으로 결론을 내면 순환이다. 또 전제가 "사업자 아님"인 처분이라 위법 결론의 목표는 Liable 방향인데 rules.json의 unlawful 목표는 ¬Liable뿐이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "사업 활동으로 볼 수 있는 정도의 계속성과 반복성이 있는 점" -/
  a1 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    continuingIntent := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Taxpayer.Cases.C2015Du48754
