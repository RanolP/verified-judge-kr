import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1985-01-22 선고 83누279 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-01-22_83누279.md` (sha256 `28323313f36df3db…`).
문장 대장: `docs/nts22/ledger/83누279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C83Nu279

namespace I1

/-!
## 쟁점 83누279-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s23] 원문: "원고가 그 주장과 같이 위 건축금지의 해제사실을 알지 못하였거나 알 수 없었는지의 여부에 구애됨이 없이 이 사건 조세채무가 당연히 성립하는 것"

이 판결이 스스로 세운 법리로 증명함: accrual_automatic
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "건축금지조치가 해제된 때로부터 1년 6월이 경과됨" -/
  f1 : w.exclusionLapsed = some true
  /-- [s15] 원문: "위 시행령 제142조 제1항제1호 제6목 본문 소정의 사실상 사용에 해당하지 아니하고" -/
  f2 : w.surchargeRaised = some [.actualUse, .listedExclusion, .buildingBanned]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "소정의 사실상 사용에 해당하지 아니하고" -/
  a1 : ¬ w.inActualUse
  /-- [s15] 원문: "위 시행규칙 소정의 공한지 제외요건에도 해당되지 않는다" -/
  a2 : ¬ w.inListedExclusion
  /-- [s19] 원문: "소정의 건축이 금지된 토지에 해당한다고는 보여지지 아니한다" -/
  a3 : ¬ w.inBuildingBan

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PropertySurchargeArises w := by
  refine ⟨hf.f1, fun g _ => ?_⟩
  cases g
  · exact ha.a1
  · exact ha.a2
  · exact ha.a3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exclusionLapsed := some true
    surchargeRaised := some [.actualUse, .listedExclusion, .buildingBanned] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C83Nu279
