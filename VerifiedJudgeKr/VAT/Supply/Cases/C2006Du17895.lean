import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-12-24 선고 2006두17895 (부가가치세매입세액불공제(환급)거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두17895.md` (sha256 `bd498736da4da562…`).
문장 대장: `docs/vat6/ledger/2006두17895.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du17895

namespace I1

/-!
## 쟁점 2006두17895-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s15] 원문: ""사업의 양도"에 해당한다고 할 것이다"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 규칙은 승계하지 않은 권리·의무의 전부가 빼도 되는 것일 때만 사업양도를 끌어낸다. 법원은 종업원을 승계하지 않았는데도 인적 설비가 핵심 구성요소가 아니라는 판단으로 사업양도를 인정했다. 종업원 미승계를 허용하는 법리(s7)는 '동일성을 유지한 포괄 양도에 해당하는 경우'를 전제하므로 규칙의 생략 가능 항목에 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "진행 중인 공사 부분" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "이 사건 사업을 계속하여 실시하였고" -/
  f2 : w.transfereeSameBusiness = some true
  /-- [s10] 원문: "종업원 등의 인적 설비는 이를 승계하지 아니한 사실" -/
  f3 : w.excluded = some [.employees]
  /-- [s8] 원문: "2004. 3. 29. 이 사건 사업의" -/
  f4 : w.date = 20040329

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    transfereeSameBusiness := some true
    excluded := some [.employees]
    date := 20040329 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2006Du17895
