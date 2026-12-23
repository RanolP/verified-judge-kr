import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-12-12 선고 97누7851 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-12_97누7851.md` (sha256 `9ab4fde6b52a9d66…`).
문장 대장: `docs/metro13/ledger/97누7851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu7851

namespace I3

/-!
## 쟁점 97누7851-3 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s19] 원문: "이 사건 토지의 일부가 다른 업종에 겸용하는 경우에 해당하여 등록세 중과 대상이 된다고 할 수는 없다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면, 원심의 위와 같은 인정판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m14] 원문: "구 지방세법(1993. 12 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항" -/
  f1 : w.lawBefore = some 4611
  /-- [m16] 원문: "구 지방세법시행령(1988. 12. 31. 대통령령 제12573호로 개정되기 전의 것) 제101조 제1항 제7호" -/
  f2 : w.decreeBefore = some 12573
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s19] 원문: "등록세 중과 대상이 된다고 할 수는 없다고 판단하였는바" -/
  f4 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "관광진흥법에 의한 관광호텔업에 사용하기 위하여 취득한 부동산은 등록세 중과 대상에서 제외되나" -/
  a1 : w.exemptIndustry
  /-- [s19] 원문: "관광호텔업을 위한 이 사건 관광호텔 건물에 부속하는 나이트클럽·사우나 영업장 등은 관광객의 휴양을 위한 숙박시설에 적합한 것으로서 관광호텔시설의 일부를 이루는 것이고" -/
  a2 : w.directUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExemptUse w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 12573
    exemptIndustry := True
    directUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C97Nu7851
