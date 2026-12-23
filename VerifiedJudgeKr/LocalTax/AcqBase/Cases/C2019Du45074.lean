import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2019-11-28 선고 2019두45074 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-11-28_2019두45074.md` (sha256 `ee8c057b47e13318…`).
문장 대장: `docs/acq10/ledger/2019두45074.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2019Du45074

namespace I1

/-!
## 쟁점 2019두45074-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s23] 원문: "이 사건 각 부동산의 취득세 과세표준은 그 감정평가액 상당인 3,097,556,000원이라고 보아야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법 시행령(2017. 7. 26. 대통령령 제28211호로 개정되기 전의 것) 제18조 제1항 제5호, 제7호" -/
  f1 : w.decreeBefore = some 28211
  /-- [s8] 원문: "교환하되" -/
  f2 : w.cause = some .exchange
  /-- [s11] 원문: "취득세 과세표준을 5,743,407,000원으로 하여" -/
  f3 : w.basisAmount = some 5743407000
  /-- [s11] 원문: "취득세 과세표준을 5,743,407,000원으로 하여 취득세 229,736,280원, 지방교육세 22,973,620원, 농어촌특별세 11,486,810원 합계 264,196,710원을 신고·납부하였다" -/
  f4 : w.costInBase = some true
  /-- [s21] 원문: "감정평가 차액 2,645,851,000원은 원고가 우성학원에 무상으로 출연(증여)한다" -/
  f5 : w.costKind = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "이 사건 감정평가 차액 2,645,851,000원 상당액은 원고가 우성학원에 증여한 것으로 이 사건 각 부동산을 취득하는 데 들었다고 할 수 없으므로" -/
  a1 : ¬ w.ownPrice ∧ ¬ w.paidAsPrice
  /-- [s24] 원문: "‘이에 준하는 비용(제7호)’에 해당한다고 볼 수도 없다" -/
  a2 : ¬ w.equivIn

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostBarredOn w .direct := by
  refine ⟨hf.f4, ?_⟩
  simp [CostGroundMet, hf.f5, ha.a1.1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 28211
    cause := some .exchange
    basisAmount := some 5743407000
    costInBase := some true
    costKind := some .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2019Du45074
