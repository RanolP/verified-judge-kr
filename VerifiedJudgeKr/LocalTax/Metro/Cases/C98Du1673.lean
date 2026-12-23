import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1999-03-26 선고 98두1673 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-03-26_98두1673.md` (sha256 `c21adc9618c30cb1…`).
문장 대장: `docs/metro13/ledger/98두1673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C98Du1673

namespace I1

/-!
## 쟁점 98두1673-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "적어도 수원보상사무소가 사용하는 이 사건 건물 부분의 소유권보존등기는 중과대상에 해당함이 분명하고"

**미증명** (no_facts): `Heavy w`·`Scope w`의 범위 요건(1985. 8. 26. 이후 `AfterScope`)에는 `related`(당해 지점과 관계되어 취득)가 필요한데, 이 판결은 '5년 이내에 취득하는 일체의 부동산등기는 중과대상'이라고 하고 수원보상사무소가 그 건물 부분을 사용한다는 점만 들었을 뿐 관계되어 취득했다고 판단하지 않았다(원심은 오히려 수원보상사무소가 신축에 관여하지 않았다고 인정했고 대법원은 이를 내부 문제라고 했다). 수원시가 대도시라는 구절은 피고의 처분 이유 안에만 있어 소재지로 옮기지 않았다. 버전과 5년 이내만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [m1] 원문: "구 지방세법시행령(1998. 7. 16. 대통령령 제15835호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 15835
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s7] 원문: "제138조 제1항 제3호를 적용하여 등록세를 중과한 사실" -/
  f4 : w.basis = .metroCorp
  /-- [s7] 원문: "제138조 제1항 제3호를 적용하여 등록세를 중과한 사실" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "원고 법인은 그 지점인 수원보상사무소를 설치한 이후" -/
  f6 : w.eventKind = .branch
  /-- [s7] 원문: "1990. 2. 5. 수원지점의 업무 중 채권자 등에 대한 손해보상업무를 담당하는 보상과를 수원보상사무소라는 명칭으로 수원시 장안구 우만동 155로 이전하여 별도로 사업자등록을 한 사실" -/
  f7 : w.eventDate = some 19900205
  /-- [s7] 원문: "수원보상사무소라는 명칭으로 수원시 장안구 우만동 155로 이전하여 별도로 사업자등록을 한 사실" -/
  f8 : w.branchRegistered = some true
  /-- [s7] 원문: "1993. 8. 10. 이 사건 건물에 관하여 소유권보존등기를 경료한 사실" -/
  f9 : w.regDate = some 19930810

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고 법인은 그 지점인 수원보상사무소를 설치한 이후 5년 이내에 이 사건 건물을 신축하여 소유권보존등기를 경료하고" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ On w 11751 19850826 ∧ Within5y w := by
  refine ⟨⟨hf.f4, hf.f5⟩, ⟨?_, Or.inl ⟨19930810, ?_, by decide⟩⟩, ha.a1⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f9]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 15835
    eventKind := .branch
    eventDate := some 19900205
    branchRegistered := some true
    regDate := some 19930810
    acqDate := some 19930630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19900205, 19930630, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C98Du1673
