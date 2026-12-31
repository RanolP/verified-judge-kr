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

이 판결이 스스로 세운 법리로 증명함: prepared_land
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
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
  /-- [s10] 원문: "여러 동의 건물(건축면적 3,212.92㎡)을 신축하여 1980. 9. 6. 및 1986. 2. 26. 각 사용승인을 받은 사실" -/
  f6 : w.priorDone = some true
  /-- [s10] 원문: "그 법이 시행되기 전에 사용승인됨으로써 그 부칙 제2조에 의하여 개발부담금이 부과되지 아니한 사실" -/
  f7 : w.priorLevied = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "한국학중앙연구원 사택 건설사업은 그 규모에 비추어 1990. 1. 1. 시행된 「개발이익환수에 관한 법률」(1989. 12. 30. 법률 제4175호로 제정된 것)에 정한 개발부담금 부과대상 개발사업에 해당하나" -/
  a1 : w.priorLeviable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PreparedLandHousing w := by
  exact ⟨hf.f1, hf.f2, ha.a1, hf.f6, 20101008, hf.f3, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    planApproved := some true
    permitDate := some 20101008
    permitArea := some 2072300
    built := some true
    priorDone := some true
    priorLevied := some false
    priorLeviable := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2013Du26507
