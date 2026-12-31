import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2001-10-23 선고 99두8770 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-10-23_99두8770.md` (sha256 `f2bd44fc64c56ba6…`).
문장 대장: `docs/devcharge5/ledger/99두8770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C99Du8770

namespace I1

/-!
## 쟁점 99두8770-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s11] 원문: "개발부담금 부과대상사업의 면적을 산정함에 있어서는 (주소 1 생략) 토지는 제외되어야 할 것이다"

**미증명** (rule_gap): 앞선 형질변경 사업으로 조성·준공되고 개발부담금의 법률관계도 종료된 토지는 뒤의 주택건설사업 면적에서 뺀다는 법리가 규칙에 없다. 규칙은 승인받은 토지 전체(1,799㎡)로 규모를 잰다. 뺀 나머지 410㎡를 permitArea로 적으면 다툰 결론을 전제로 받는 것이 된다. 이 사건 사업에서 대지조성 공사를 했는지에 관한 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주택건설촉진법에 의한 민영주택건설 사업계획승인을 받고" -/
  f1 : w.kind = some .housing
  /-- [s8] 원문: "주택건설촉진법에 의한 민영주택건설 사업계획승인을 받고" -/
  f2 : w.planApproved = some true
  /-- [s8] 원문: "한편 원고는 1996. 1. 16. (주소 1 생략) 대 1,389㎡, (주소 9 생략) 대 410㎡" -/
  f3 : w.permitDate = some 19960116
  /-- [s8] 원문: "(주소 1 생략) 대 1,389㎡, (주소 9 생략) 대 410㎡" -/
  f4 : w.permitArea = some 179900
  /-- [s8] 원문: "원고는 1994. 8. 18. 서울 노원구" -/
  f5 : w.capitalRegion = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    planApproved := some true
    permitDate := some 19960116
    permitArea := some 179900
    capitalRegion := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C99Du8770
