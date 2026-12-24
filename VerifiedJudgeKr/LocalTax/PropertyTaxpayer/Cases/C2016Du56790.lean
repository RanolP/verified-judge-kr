import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2017-03-09 선고 2016두56790 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-09_2016두56790.md` (sha256 `e48e50deae1349b5…`).
문장 대장: `docs/prop107/ledger/2016두56790.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du56790

namespace I1

/-!
## 쟁점 2016두56790-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s10] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): 환지예정지의 종전 토지 소유자가 사실상 소유자라는 명제가 원심 판단과 "오해한 잘못이 없다"는 적용 문장에만 있다. 이 판결 자체의 일반 법리로 적혀 있지 않고, 뒤 판결(2023두30529)의 정리를 당겨 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2014년도 재산세와 지방교육세를 부과" -/
  f1 : 20140101 ≤ w.taxDate ∧ w.taxDate ≤ 20141231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20140601 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du56790
