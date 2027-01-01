import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2022-01-27 선고 2017두52719 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두52719.md` (sha256 `51b2a655cd0879a8…`).
문장 대장: `docs/cit41/ledger/2017두52719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2017Du52719

namespace I1

/-!
## 쟁점 2017두52719-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s24] 원문: "안분한 금액을 임대료로 보아 익금에 산입하여야 한다"

이 판결이 스스로 세운 법리로 증명함: deferred_rent_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "임대차기간 만료 후에는 원고에게 건물의 소유권을 무상으로 이전하기로" -/
  f1 : w.method = .deferredRent
  /-- [s13] 원문: "임대차기간 만료 시점의 이 사건 건물의 시가를 감정평가한 금액" -/
  f2 : w.officeBasis = some .expiryValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "이 사건과 같이 임대료로 임대차기간 만료 시에 건물의 소유권을 이전받기로 하는 경우" -/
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

end VJK.CIT.AssetCost.Cases.C2017Du52719
