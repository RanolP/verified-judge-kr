import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2009-12-24 선고 2008두3968 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-12-24_2008두3968.md` (sha256 `713dba4061ac25a6…`).
문장 대장: `docs/devcharge5/ledger/2008두3968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2008Du3968

namespace I1

/-!
## 쟁점 2008두3968-1 — 보정용

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "대지조성공사를 하였는지 여부에 관하여 살펴본 후 그에 따라 이 사건 아파트 건설사업이 개발부담금 부과대상사업에 해당하는지를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 부과대상이 아니라고 "볼 여지가 있다"고만 하고 대지조성공사를 하였는지를 심리하라며 파기환송했다. 공사를 하지 않았다면 대상이 아니라는 조건부 결론만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 주택건설촉진법에 의한 민영주택건설사업계획 승인을 얻어" -/
  f1 : w.kind = some .housing
  /-- [s8] 원문: "구 주택건설촉진법에 의한 민영주택건설사업계획 승인을 얻어" -/
  f2 : w.planApproved = some true
  /-- [s8] 원문: "원고가 2000. 8. 4. 피고로부터" -/
  f3 : w.permitDate = some 20000804
  /-- [s8] 원문: "서울 강남구 (주소 생략) 대 32,259㎡ 지상에" -/
  f4 : w.permitArea = some 3225900
  /-- [s8] 원문: "서울 강남구 (주소 생략) 대 32,259㎡" -/
  f5 : w.capitalRegion = some true
  /-- [s8] 원문: "위 토지에 대하여는 별다른 인·허가 절차를 받은 바 없는 사실" -/
  f6 : w.landPermit = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.landWork = some false → ¬ Covered w := by
  exact fun h => not_covered_housing w hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    planApproved := some true
    permitDate := some 20000804
    permitArea := some 3225900
    capitalRegion := some true
    landPermit := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2008Du3968
