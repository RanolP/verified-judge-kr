import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2022-01-27 선고 2018두39027 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2018두39027.md` (sha256 `ffee53693ea2f645…`).
문장 대장: `docs/cit41/ledger/2018두39027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2018Du39027

namespace I1

/-!
## 쟁점 2018두39027-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s26] 원문: "안분한 금액을 임대료로 보아 익금에 산입해야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로" -/
  f1 : w.method = .deferredRent
  /-- [s14] 원문: "이 사건 각 건축물의 토지사용기간 만료 시 가액을 토지사용기간으로 안분한 금액을 기초로" -/
  f2 : w.officeBasis = some .expiryValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "실질적으로 이 사건 토지의 임대료의 일부를 후불로 지급받는 것에 해당한다고 보고" -/
  a1 : w.transferIsRent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeRight w := by
  exact ⟨fun _ => ha.a1, _, hf.f2, by simp [basis, hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .deferredRent
    officeBasis := some .expiryValue
    transferIsRent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2018Du39027
