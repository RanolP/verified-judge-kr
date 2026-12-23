import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1986-09-09 선고 85누68 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누68.md` (sha256 `75eb4c6d4a4bf303…`).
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

**미증명** (no_facts): ¬ Heavy w는 처분이 근거로 삼은 재산 종류(ground)가 정해져야 증명되는데, 판결문에는 과세관청의 처분 내용(무엇을 근거로 중과했는지)을 말하는 문장이 없다. 골프연습장용 토지가 고급오락장의 부속토지로서 중과된다는 것은 법령 설명(s9~s14 앞부분)으로만 나온다. 토지가 부속토지가 아니라는 법원의 판단에서 부속토지 요건(Attached w)이 깨진다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들이 이 사건 토지를 매수할때" -/
  f1 : w.object = .land
  /-- [s14] 원문: "소외 윤영렬이 종전에 매도인으로부터 위 토지를 임차하여 설치한 골프연습장시설" -/
  f2 : w.venue = .golfRange
  /-- [s14] 원문: "위 토지를 불법점유하면서 골프연습장을 계속 경영하고 있다는 것이니" -/
  f3 : w.operating = true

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
    operating := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C85Nu68
