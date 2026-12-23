import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2012-05-09 선고 2010두22597 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두22597.md` (sha256 `8d299921c52e3c60…`).
문장 대장: `docs/pit98/ledger/2010두22597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2010Du22597

namespace I1

/-!
## 쟁점 2010두22597-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s14] 원문: "이 사건 토지의 양도시기로서 이 사건 양도소득이 원고에게 귀속된 날은 이 사건 수용보상금의 공탁일인 2004. 12. 2.이 아니라 위 판결의 확정일인 2010. 5. 13.로 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: matured
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2010. 12. 27. 법률 제10408호로 개정되기 전의 것) 제98조" -/
  f1 : w.lawBefore = some 10408
  /-- [m1] 원문: "구 소득세법 시행령(2010. 12. 30. 대통령령 제22580호로 개정되기 전의 것) 제162조 제1항" -/
  f2 : w.decreeBefore = some 22580
  /-- [s14] 원문: "이 사건 토지의 양도시기로서" -/
  f3 : w.acquisition = false
  /-- [s12] 원문: "원고 명의로 등기된 이 사건 토지를 수용하면서" -/
  f4 : w.kind = .expropriation
  /-- [s12] 원문: "2004. 12. 16. 이 사건 토지에 관한 소유권이전등기를 마친 사실" -/
  f5 : w.reg = some 20041216
  /-- [s12] 원문: "그 판결은 2010. 5. 13. 확정된 사실" -/
  f6 : w.suitFinal = some 20100513
  /-- [s15] 원문: "이 사건 토지의 양도시기가 수용보상금의 공탁일인 2004. 12. 2.이라는 전제 아래" -/
  f7 : w.premise = some (.on 20041202)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 공탁금에 관한 원고의 권리는 위 판결이 확정된 때에 비로소 그 실현의 가능성에 있어 상당히 높은 정도로 성숙·확정되었다고 할 것" -/
  a1 : w.matured 20100513

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  exact (Timing.matured 20100513 ha.a1).unlawful hf.f7 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10408
    decreeBefore := some 22580
    kind := .expropriation
    reg := some 20041216
    suitFinal := some 20100513
    premise := some (.on 20041202)
    matured := fun d => d = 20100513 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2010Du22597
