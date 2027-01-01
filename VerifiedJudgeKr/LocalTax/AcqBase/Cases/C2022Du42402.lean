import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2022-12-01 선고 2022두42402 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-12-01_2022두42402.md` (sha256 `730a674887073155…`).
문장 대장: `docs/acq10/ledger/2022두42402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2022Du42402

namespace I1

/-!
## 쟁점 2022두42402-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s16] 원문: "이 사건 체납관리비는 구 지방세법 시행령 제18조 제1항 제5호 또는 제7호에서 정한 간접비용에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: agreed_debt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2021. 12. 28. 법률 제18655호로 개정되기 전의 것) 제10조 제5항 제4호" -/
  f1 : w.lawBefore = some 18655
  /-- [m1] 원문: "구 지방세법 시행령(2018. 12. 31. 대통령령 제29437호로 개정되기 전의 것) 제18조 제1항 제5호, 제7호" -/
  f2 : w.decreeBefore = some 29437
  /-- [s9] 원문: "경매절차에서 서울 광진구 ○○동에 있는 집합건물 중 구분건물 11개 호실(일부는 그 공유지분을 말한다. 이하 ‘이 사건 부동산’이라 한다)을 취득하고" -/
  f3 : w.cause = some .sale
  /-- [s10] 원문: "이 사건 부동산의 취득세 과세표준인 사실상의 취득가격에 포함시켜" -/
  f4 : w.costInBase = some true
  /-- [s10] 원문: "전 소유자가 체납한 관리비 중 「집합건물의 소유 및 관리에 관한 법률」(이하 ‘집합건물법’이라 한다) 제18조에 따라 원고에게 승계된 공용부분에 관한 부분" -/
  f5 : w.costKind = some .assumedDebt
  /-- [s19] 원문: "이 사건 체납관리비는 당사자의 약정이 아니라 법률의 규정에 따라 원고에게 승계된 것이므로" -/
  f6 : w.byAgreement = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 체납관리비가 구 지방세법 시행령 제18조 제1항 제5호의 비용에 준하는 비용으로서 같은 항 제7호에서 정한 간접비용에 해당한다고 보기도 어렵다" -/
  a1 : ¬ w.equivIn

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostBarredOn w .named ∧ CostBarredOn w .equivalent := by
  refine ⟨⟨hf.f4, ?_⟩, hf.f4, fun h => ha.a1 h.2⟩
  simp [CostGroundMet, NamedIn, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 18655
    decreeBefore := some 29437
    cause := some .sale
    costInBase := some true
    costKind := some .assumedDebt
    byAgreement := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2022Du42402
