import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2014-12-24 선고 2013두26507 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-12-24_2013두26507.md` (sha256 `08e80545651af8dc…`).
문장 대장: `docs/devcharge5/ledger/2013두26507.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2013Du26507

namespace I1

/-!
## 쟁점 2013두26507-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖추지 못했다(또는 부과 대상에서 빠진다)
[s11] 원문: "개발부담금 부과대상에서 제외되는 개발사업이라고 봄이 타당하다"

**미증명** (rule_gap): 법원은 시행령 별표 1 제1호 단서(부과대상 개발사업의 시행으로 조성이 끝난 토지에서 시행하는 주택건설사업의 제외)와, 앞선 사업에 부담금이 실제 부과됐는지는 묻지 않는다는 법리(s9)로 결론을 냈다. 그 단서를 규칙으로 옮겨도 앞선 사택 건설사업이 "부과대상 개발사업"이라는 판단(s10)이 있어야 하는데, 법 시행 전에 끝난 사업도 그런지가 원심과 대법원이 갈린 다툼의 핵심이어서 전제로 받으면 순환이다. 이 사업에서 대지조성 공사를 했는지는 인정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주택건설 사업계획승인을 받고" -/
  f1 : w.kind = some .housing
  /-- [s10] 원문: "주택건설 사업계획승인을 받고" -/
  f2 : w.planApproved = some true
  /-- [s10] 원문: "원고는 2010. 10. 8. 성남시" -/
  f3 : w.permitDate = some 20101008
  /-- [s10] 원문: "20,723㎡를 신청면적으로 하여 주택건설 사업계획승인을 받고" -/
  f4 : w.permitArea = some 2072300
  /-- [s10] 원문: "이 사건 공동주택 건설공사를 완료한 다음" -/
  f5 : w.built = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    planApproved := some true
    permitDate := some 20101008
    permitArea := some 2072300
    built := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2013Du26507
