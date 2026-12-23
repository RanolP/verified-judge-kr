import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-04-25 선고 88누6955 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-25_88누6955.md` (sha256 `40f816e7cecb08b4…`).
문장 대장: `docs/metro13/ledger/88누6955.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C88Nu6955

namespace I1

/-!
## 쟁점 88누6955-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s21] 원문: "등록세의 중과세율이 적용된다는 전제하에 이 사건 과세처분을 한 것이 위법하다고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 법원은 원고가 구 시행령 제101조 제3호의 '외자도입법의 규정에 의한 외국인투자기업'(투자인가를 받은 기업 포함)이어서 등록세 중과세율 적용이 배제된다고 판단했다. 규칙의 단서(`Exempt`, `ExemptUse`)는 제외 업종에 부동산을 직접 사용하는 경우(`exemptIndustry ∧ directUse`)만 옮겼고, 기업의 유형 자체로 중과가 배제되는 제101조 제3호(외국인투자기업)는 담고 있지 않다. 판결문에는 부동산을 직접 사용했다는 구절도, 어떤 등기(법인등기인지 부동산등기인지)·설립·소재지·날짜인지 말하는 인정사실도 없어 `¬ Heavy w`도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1986.1.31. 법률 제3878호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 3878
  /-- [m2] 원문: "같은법시행령(1986.12.31. 대통령령 제12028호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 12028
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s21] 원문: "등록세의 중과세율이 적용된다는 전제하에 이 사건 과세처분을 한 것" -/
  f4 : w.tax = .registration

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3878
    decreeBefore := some 12028 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C88Nu6955
