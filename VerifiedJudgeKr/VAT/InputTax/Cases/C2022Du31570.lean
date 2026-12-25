import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2023-05-18 선고 2022두31570 (법인세등부과처분취소·경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2022두31570_31587.md` (sha256 `bcd9367402f695f9…`).
문장 대장: `docs/vat17/ledger/2022두31570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2022Du31570

namespace I1

/-!
## 쟁점 2022두31570-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s40] 원문: "이 사건 설계용역비 상당액이 불공제대상 매입세액에 해당한다고 본 원심의 결론은 정당하다"

**미증명** (rule_gap): 다툼은 들러리 입찰용 설계용역비의 사업 관련성이다. 관련성은 "목적과 경위에 비추어 개별 판단"하는 평가 요건이고 그 부정을 전제로 받으면 결론과 같다. 규칙에 들러리 입찰 지출에서 관련성을 정하는 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "2010년 제1기 매출세액에서 공제하였다" -/
  f1 : w.supplyYear = some 2010

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2010 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2022Du31570
