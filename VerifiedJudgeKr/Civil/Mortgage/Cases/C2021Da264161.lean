import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2021-12-16 선고 2021다264161 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2021다264161.md` (sha256 `81c66d485a30e868…`).
문장 대장: `docs/mort360/ledger/2021다264161.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2021Da264161

namespace I1

/-!
## 쟁점 2021다264161-1 — 검증용(사후 검증)

법원의 결론: 그 채권은 (판결이 든 확정 시점을 기준으로) 근저당권으로 담보된다
[s35] 원문: "이 사건 근저당권의 피담보채무는 1, 3차 대출채무라고 봄이 타당하다"

**미증명** (no_facts): 순환. 사실로 적힌 것은 채무자의 전용신청(s14)뿐이고 우리은행이 받아들였다는 구절이 없다. 3차 대출을 피담보채무에 더하기로 합의했다는 것은 다툰 점에 대한 법원의 평가(s32 "합의하였다고 볼 수 있다", s33)여서 전제로 받지 않았다. 합의가 있었다면 범위가 바뀐다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채권최고액 972,000,000원인 1순위 근저당권설정등기" -/
  f1 : w.kind = some .keun
  /-- [s10] 원문: "채권최고액 972,000,000원" -/
  f2 : w.maxAmount = some 972000000
  /-- [s13] 원문: "2011. 11. 8. 대출금액 150,000,000원" -/
  f3 : w.principalOn = some 20111108

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "1차 대출채무가 확정되기 전에" -/
  a1 : w.changeBeforeFix = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.changeAgreed = some true → ScopeChanged w := by
  exact fun h => ⟨h, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun,
    maxAmount := some 972000000,
    principalOn := some 20111108,
    changeBeforeFix := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2021Da264161
