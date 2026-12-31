import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2015-11-26 선고 2014두43349 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-11-26_2014두43349.md` (sha256 `3c531f92dffae7cb…`).
문장 대장: `docs/devcharge5/ledger/2014두43349.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du43349

namespace I1

/-!
## 쟁점 2014두43349-1 — 보정용

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s13] 원문: "대지조성공사를 수반하지 않은 주택건설사업으로서 개발부담금 부과대상에 해당하지 않는다고 할 것이다"

**미증명** (no_facts): 순환: 이 사업에 대지조성이 수반됐는지가 다툰 쟁점이고(원심은 일부 수반됐다고 보았다), 이를 부정하는 구절은 결론 문장(s13)의 평가뿐이다. 인정사실은 공사총괄표에 '부지조성 없음'이라고 기재된 것, 토공사비가 10,364,344원인 것, 조성에 관한 인·허가가 없었던 것이어서 그 자체로 공사를 하지 않았다는 사실은 아니다. 공사를 하지 않았다면 대상이 아니라는 조건부 결론만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주택건설사업에 대하여 사업계획승인을 받은 다음" -/
  f1 : w.kind = some .housing
  /-- [s12] 원문: "이 사건 주택건설사업에 대하여 사업계획승인을 받은 다음" -/
  f2 : w.planApproved = some true
  /-- [s12] 원문: "주식회사 피에이치피가 2007. 4. 16. 구 주택법에 따라" -/
  f3 : w.permitDate = some 20070416
  /-- [s12] 원문: "이 사건 토지의 조성에 대하여는 인·허가를 받지 않은 사실" -/
  f4 : w.landPermit = some false
  /-- [s12] 원문: "이 사건 아파트를 신축하고" -/
  f5 : w.built = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.landWork = some false → ¬ Covered w := by
  exact fun h => not_covered_housing w hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    planApproved := some true
    permitDate := some 20070416
    landPermit := some false
    built := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2014Du43349
