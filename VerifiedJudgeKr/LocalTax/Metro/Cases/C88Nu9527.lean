import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1990-01-23 선고 88누9527 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-23_88누9527.md` (sha256 `b78f82d9a9793bf4…`).
문장 대장: `docs/metro13/ledger/88누9527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C88Nu9527

namespace I1

/-!
## 쟁점 88누9527-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s17] 원문: "등록세의 중과세율을 적용하여 한 과세처분이 위법하다고 본 원심의 판단은 정당하고"

**미증명** (rule_gap): 중과된 것은 원고의 '각 법인설립 및 증자등기'(구 지방세법 제138조 제1항 제1호·제2호의 법인등기)이고, 규칙은 부동산등기·취득의 중과(제3호·제4호, 제112조 제3항, 제13조)만 옮겼다(rules_notes §4). 또 중과 배제 사유인 구 시행령 제101조 제3호의 외국인투자기업(투자인가를 받은 기업 포함)은 기업 유형에 따른 배제여서 규칙의 `Exempt`(제외 업종에 직접 사용)에 담겨 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법 (1986.12.31. 법률 제3878호로 개정되기 전의 것) 제138조 제1항" -/
  f1 : w.lawBefore = some 3878
  /-- [m2] 원문: "동법시행령 (1986.12.31. 대통령령 제12028호로 개정되기 전의 것) 제101조 제3호" -/
  f2 : w.decreeBefore = some 12028
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s17] 원문: "등록세의 중과세율을 적용하여 한 과세처분" -/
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

end VJK.LocalTax.Metro.Cases.C88Nu9527
