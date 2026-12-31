import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2007-01-11 선고 2005다28082 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2007-01-11_2005다28082.md` (sha256 `8ea1293dc8da7bc0…`).
원심: 서울고등법원 2005-04-29 선고 2004나64489, precedent-kr `민사/하급심/서울고등법원_2005-04-29_2004나64489.md` (sha256 `c74b645aaeacfe78…`).
문장 대장: `docs/tort766/ledger/2005다28082.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da28082

namespace I1

/-!
## 쟁점 2005다28082-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s25] 원문: "이러한 원심의 판단에는 불법행위책임에 있어서 단기소멸시효의 기산점에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있으므로"

**미증명** (other): 순환: 손해 및 가해자를 안 날이 언제인가가 상고이유 제2점의 핵심이고 원심(1999. 11. 이전)과 대법원(적어도 2000. 9. 18.경 이후)이 갈렸다(s23, s24). 대법원의 평가를 knewOn의 전제로 받으면 ¬ ShortLapsed w는 날짜 계산만 남는다. 안 날을 사실에서 끌어내는 규칙은 없다. 소 제기일(2002. 12. 13.)은 원심 a178에서 옮겼다. 안 날 판단을 받았을 때 2003. 9. 1.까지는 단기 기간이 지나지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "감사인으로서의 주의의무를 다하지 못한 불법행위에 해당한다는 것을 안 것, 즉 피고들을 상대로 손해배상청구를 할 수 있다는 것을 안 시점" -/
  f1 : w.basis = .tort
  /-- [원심 서울고등법원 2005-04-29 선고 2004나64489 · a178] 원문: "2002. 12. 13. 제기된 사실은 기록상 명백하므로"
  상급심에서 파기·배척되지 않음: 대법원은 안 날(기산점)에 관한 원심 판단만 파기했다(s23~s25). 소 제기일은 원심이 기록상 명백하다고 인정한 사실이고 파기 사유가 아니다. -/
  f2 : w.claimDate = some 20021213

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "안 시점은 적어도 위 회계감사에 대한 별도의 감리 결과를 기초로 피고 회계법인 및 그 소속 피고 공인회계사들에 대한 증권선물위원회의 징계건의가 있었던 2000. 9. 18.경 내지는 그에 따른 재경부장관의 징계처분이 있었던 2001. 1. 2.경 이후로 봄이 상당하다" -/
  a1 : ∀ k, w.knewOn k → 20000901 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20030901 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20010102
    claimDate := some 20021213 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2005Da28082
