import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1996-03-12 선고 96도133 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1996-03-12_96도133.md` (sha256 `280c368da1183103…`).
문장 대장: `docs/wage36/ledger/96도133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C96Do133

namespace I1

/-!
## 쟁점 96도133-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s10] 원문: "원심의 위 인정과 판단은 정당하다"

**미증명** (no_facts): 본문 요건 가운데 퇴직(Terminated)을 뒷받침하는 구절이 없다. 판결문은 이복례가 영업양도 때 사직서를 내고 퇴직금을 받은 것이 형식적인 퇴직·재입사에 불과해 계속근로관계가 단절되지 않았다고만 하고, 그 뒤 실제로 언제 어떻게 퇴직했는지는 적지 않았다(제30조 기간 내 미지급이라는 서술에서 퇴직을 미루어 짐작할 수 있을 뿐이다). 그래서 Offense w는 증명하지 못하고 사용자, 14일 이내 미지급, 책임조각 불해당만 부분 증명했다. NonPayment w는 내렸다: 1980. 12. 31. 전 퇴직은 청산 요구 뒤의 기한으로 가르는데(구 근로기준법 제30조), 판결문에 퇴직일이나 퇴직 시기를 말하는 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s8] 원문: "피고인이 공소외 이광주로부터 이 사건 공장의 영업일체를 양수한 사실" -/
  f2 : w.role = some .owner
  /-- [s9] 원문: "근로기준법 제30조에서 정한 기간 내에 계속근로연수에 상응하는 퇴직금 중 일부 미지급된 금액의 퇴직금을 지급하지 아니한 것" -/
  f3 : w.paidWithin14 = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 이복례의 계속근로관계가 단절되지 아니하므로" -/
  a1 : w.worker
  /-- [s9] 원문: "계속근로연수에 상응하는 퇴직금 중 일부 미지급된 금액의 퇴직금" -/
  a2 : w.owed
  /-- [s12] 원문: "퇴직금을 지급할 수 없었던 불가피한 사정이 있다고 볼 수 없음" -/
  a3 : ¬ w.impossible

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w ∧ ¬ Excused w := by
  have _ := hf.f1
  exact ⟨Or.inl (Or.inl hf.f2), not_excused_of_avoidable w ha.a3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .owner
    paidWithin14 := some false
    worker := True
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C96Do133
