import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1986-09-09 선고 85누68 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누68.md` (sha256 `75eb4c6d4a4bf303…`).
원심: 대구고등법원 1984-12-28 선고 84구172, precedent-kr `세무/하급심/대구고등법원_1984-12-28_84구172.md` (sha256 `d9a6e010b5b1adae…`).
문장 대장: `docs/lux13/ledger/85누68.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu68

namespace I1

/-!
## 쟁점 85누68-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s15] 원문: "원고들이 취득세중과세의 대상이 되는 골프연습장용 토지를 취득한 것으로 볼 수 없다고 한 원심의 판단은 정당하고"

**미증명** (other): 원심에서 처분의 근거(고급오락장용 토지)를 가져왔다. 남는 전제는 이미 판단 전제로 둔 '부속토지가 아니다'(¬ attachedLand, s14) 하나뿐인데, 그것이 이 사건의 다툼이고 그 하나로 ¬ Heavy w가 곧바로 나온다. 사실(시설을 매매목적에서 제외, 제3자의 불법점유)에서 부속토지 여부를 끌어내는 규칙은 없다. 판단 하나가 결론인 증명은 세지 않았다(사람이 정할 것).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들이 이 사건 토지를 매수할때" -/
  f1 : w.object = .land
  /-- [s14] 원문: "소외 윤영렬이 종전에 매도인으로부터 위 토지를 임차하여 설치한 골프연습장시설" -/
  f2 : w.venue = .golfRange
  /-- [s14] 원문: "위 토지를 불법점유하면서 골프연습장을 계속 경영하고 있다는 것이니" -/
  f3 : w.operating = true
  /-- [원심 대구고등법원 1984-12-28 선고 84구172 · a14] 원문: "소정의 고급오락장용토지 즉 골프연습장용 건축물에 부속된 토지에 해당한다하여"
  상급심에서 파기·배척되지 않음: 처분의 근거로 당사자 사이에 다툼 없는 사실(a16) -/
  f4 : w.ground = .entertainment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고들은 골프연습장 부속토지를 매수한 것이 아니라 나대지를 매수한 것이라 할 것이고" -/
  a1 : ¬ w.attachedLand

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Attached w := by
  intro h
  rcases h with h | h
  · exact h hf.f1
  · exact ha.a1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .land
    venue := .golfRange
    operating := true
    ground := .entertainment }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu68
