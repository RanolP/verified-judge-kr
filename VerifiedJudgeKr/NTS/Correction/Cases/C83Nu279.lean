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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "건축금지조치가 해제된 때로부터 1년 6월이 경과됨" -/
  f1 : w.exclusionLapsed = some true
  /-- [s10] 원문: "그 지상에 건물이 건축되지 아니한 채" -/
  f2 : w.noStructure = some true
  /-- [s10] 원문: "원고가 이를 1974년경 이후 동인석재산업주식회사에 임대하여 위 소외 회사는 나대지상태인 위 대지를" -/
  f3 : w.ownerUsesDirectly = some false
  /-- [s18] 원문: "2층 이하건물을 건축할 수 있도록 위 건축금지가 해제된 사실" -/
  f4 : w.buildable = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "소정의 사실상 사용에 해당하지 아니하고" -/
  a1 : ¬ w.inActualUse
  /-- [s26] 원문: "공장용 토지 혹은 특정용도에 사용중인 토지로서 공한지에서 제외되어야 한다는 원고의 주장을 배척한 조치는 기록에 의하면 정당하고" -/
  a2 : ¬ w.inListedExclusion

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PropertySurchargeArises w := by
  refine ⟨hf.f2, hf.f1, fun g _ => ?_⟩
  cases g
  · exact ha.a1
  · exact ha.a2
  · exact fun h => h hf.f3
  · exact fun h => h hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noStructure := some true
    exclusionLapsed := some true
    ownerUsesDirectly := some false
    buildable := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C83Nu279
