import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-04-11 선고 2017두57899 (증여세경정거부처분취소[신주인수권부사채 거래의 증여세 과세요건에 관한 사건])

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두57899.md` (sha256 `4f346d28ab146208…`).
문장 대장: `docs/gift2/ledger/2017두57899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2017Du57899

namespace I1

/-!
## 쟁점 2017두57899-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s18] 원문: "원심의 위와 같은 판단에"

이 판결이 스스로 세운 법리로 증명함: underwriter_meaning
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 회사로부터 신주인수권부사채를 취득하여" -/
  f1 : w.viaIntermediary
  /-- [s10] 원문: "이 사건 회사로부터 신주인수권부사채를 취득하여 위 사채에서 분리된 이 사건 신주인수권을 원고에게 곧바로 매도한 사실" -/
  f2 : ¬ w.directFromIssuer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "단지 이자수익 및 매도차익을 얻기 위한 투자자의 지위에서 신주인수권부사채를 취득하였다" -/
  a1 : ¬ w.resellPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Holds w .cbOverAllot := by
  intro h
  rcases h.2 with hd | ⟨_, hr⟩
  · exact hf.f2 hd
  · exact ha.a1 hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    viaIntermediary := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두57899-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s44] 원문: "해석"

**미증명** (other): §42③ 예외의 두 요건 중 원고와 거래 상대방 사이에 특수관계가 없다는 사실이 적혀 있지 않다. 결론 문장에서 두 요건을 쪼개 받지 않았다. §2④ 부분도 종합 판단 문장뿐이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "사업상 목적이 있는 거래에 해당한다" -/
  a1 : ¬ w.onlyTaxPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ¬ Holds w .reconstructed := by
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2017Du57899
