import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-12-12 선고 2011두7557 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-12_2011두7557.md` (sha256 `14db17afddfb59c8…`).
문장 대장: `docs/pit104/ledger/2011두7557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2011Du7557

namespace I1

/-!
## 쟁점 2011두7557-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s14] 원문: "중과세율을 적용한 이 사건 처분이 적법하다고 판단한 것은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: buyer_position, reg_feasible_special
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 양도를 미등기양도자산의 양도로 보아 구 소득세법 제104조 제1항 제3호가 규정한 중과세율을 적용한 이 사건 처분" -/
  f1 : w.applied = .unregistered
  /-- [s12] 원문: "2006. 4. 28. 소외 2에게 이 사건 아파트에 관한 권리를 1,905,535,500원에 양도" -/
  f2 : w.transferDate = some 20060428
  /-- [s12] 원문: "이 사건 아파트를 분양받을 수 있는 권리를 취득" -/
  f3 : w.asset = .acquireRight
  /-- [s12] 원문: "소외 2는 그 무렵 소외 4 회사에 잔금 74,464,500원을 납부하고 2006. 9. 4. 이 사건 아파트에 관한 소유권이전등기를 마친 사실" -/
  f4 : w.reg = .absent
  /-- [s12] 원문: "전체 분양대금 848,215,000원 중 74,464,500원을 제외한 나머지 분양대금을 모두 납부한 사실" -/
  f5 : w.mostlyPaid = some true
  /-- [s12] 원문: "2005. 12. 29. 그 소유권보존등기도 마쳐져 잔금 완납시 곧바로 입주가 가능하였던 사실" -/
  f6 : w.readyOnBalance = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "중과세 적용을 회피할 의도로 일부 잔금만을 미지급한 상태에서" -/
  a1 : w.evasiveUnpaid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Applies w := by
  rw [applies_unregistered hf.f1]
  refine ⟨?_, Or.inr (Or.inl hf.f3), ?_, ?_⟩
  · simp [Since, hf.f2]
  · simp [Registered, hf.f4]
  · exact fun h => h.2.2.2 ⟨hf.f5, hf.f6, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20060428
    asset := .acquireRight
    mostlyPaid := some true
    readyOnBalance := some true
    evasiveUnpaid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2011Du7557
