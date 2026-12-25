import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2006-10-26 선고 2005두3714 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-26_2005두3714.md` (sha256 `77fe06cd83e4ff83…`).
문장 대장: `docs/nts47/ledger/2005두3714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2005Du3714

namespace I3

/-!
## 쟁점 2005두3714-3 — 보정용

법원의 결론: 적법
[s32] 원문: "위반된다고 할 수 없다고 한 판단은 옳고"

**미증명** (rule_gap): 쟁점은 구 상증법 제78조②의 "대통령령이 정하는 평가가액의 차이" 위임이 조세법률주의·포괄위임금지에 어긋나는지다. 위헌 심사 규칙은 없다. 과소납부 사실과 정당한 사유 배척만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "상속개시일 이후에 고시된 개별공시지가를 적용하여 상속세를 적게 납부한 것" -/
  f1 : w.payment = .short

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "가산세를 면제할 수 있는 정당한 사유가 된다고 할 수 없다" -/
  a1 : ¬ w.justified

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : UnpaidBreach w := by
  simp [UnpaidBreach, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := .short }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2005Du3714
