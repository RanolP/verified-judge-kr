import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2015-03-26 선고 2012두13511 (취득세등중과세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-26_2012두13511.md` (sha256 `774178d1af4be1b2…`).
문장 대장: `docs/metro13/ledger/2012두13511.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2012Du13511

namespace I1

/-!
## 쟁점 2012두13511-1 — 검증용(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: within5y_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 지방세법 제13조 제2항 제1호, 구 지방세법 시행령 제27조 제3항 후단에 따른 취득세 중과세율을 적용하여" -/
  f1 : w.basis = .metroCorp
  /-- [s12] 원문: "구 지방세법 제13조 제2항 제1호, 구 지방세법 시행령 제27조 제3항 후단에 따른 취득세 중과세율을 적용하여" -/
  f2 : w.tax = .acquisition
  /-- [s12] 원문: "원고는 2011. 1. 18. 대도시 내인 성남시 분당구 (주소 1 생략)에 부동산매매업, 부동산임대업 등을 목적사업으로 하여 설립된 법인인 사실" -/
  f3 : w.eventKind = .establishment
  /-- [s12] 원문: "원고는 2011. 1. 18. 대도시 내인 성남시 분당구 (주소 1 생략)에 부동산매매업, 부동산임대업 등을 목적사업으로 하여 설립된 법인인 사실" -/
  f4 : w.eventDate = some 20110118
  /-- [s12] 원문: "원고는 2011. 1. 18. 대도시 내인 성남시 분당구 (주소 1 생략)에 부동산매매업, 부동산임대업 등을 목적사업으로 하여 설립된 법인인 사실" -/
  f5 : w.eventPlace = some .capital
  /-- [s12] 원문: "2011. 3. 31. 부동산 임의경매를 통해 대도시 내인 서울 강동구 (주소 2 생략)(이하 ‘이 사건 부동산’이라 한다)를 881,500,000원에 취득한 사실" -/
  f6 : w.acqDate = some 20110331
  /-- [s12] 원문: "2011. 3. 31. 부동산 임의경매를 통해 대도시 내인 서울 강동구 (주소 2 생략)(이하 ‘이 사건 부동산’이라 한다)를 881,500,000원에 취득한 사실" -/
  f7 : w.propPlace = some .seoul

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  simp only [Heavy, hf.f1]
  refine ⟨?_, ?_, ?_⟩
  · simp only [TriggerMet, hf.f3]
    exact ⟨.capital, hf.f5, Or.inl ⟨hf.f1, hf.f2⟩⟩
  · exact ⟨.seoul, hf.f7, trivial, fun _ => rfl⟩
  · exact Or.inl (Or.inl ⟨⟨hf.f1, hf.f2⟩, 20110118, 20110331, hf.f4, hf.f6, by decide, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .acquisition
    eventDate := some 20110118
    eventPlace := some .capital
    acqDate := some 20110331
    propPlace := some .seoul }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2012Du13511
