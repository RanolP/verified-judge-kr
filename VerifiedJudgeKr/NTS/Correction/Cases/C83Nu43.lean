import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1983-06-14 선고 83누43 (재단세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-14_83누43.md` (sha256 `1316777b55d5e38e…`).
문장 대장: `docs/nts22/ledger/83누43.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C83Nu43

namespace I1

/-!
## 쟁점 83누43-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s9] 원문: "원고 주장과 같이 위 건축금지의 해제사실을 알지 못하였거나 알 수 없었는지의 여부에 구애됨이 없이 이 사건 조세채무가 성립한다고 판시한 원심조치는 정당하여"

이 판결이 스스로 세운 법리로 증명함: accrual_automatic
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "건축금지가 해제된 때로부터 1년 6월이 경과됨" -/
  f1 : w.exclusionLapsed = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.surchargeRaised = none
  /-- [s8] 원문: "그 지상에 건축물이 없는 대지로서" -/
  f3 : w.noStructure = some true

theorem holding (w : World) (hf : Findings w) : PropertySurchargeArises w := by
  exact ⟨hf.f3, hf.f1, fun g hg => by simp [hf.f2] at hg⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exclusionLapsed := some true
    surchargeRaised := none
    noStructure := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C83Nu43
