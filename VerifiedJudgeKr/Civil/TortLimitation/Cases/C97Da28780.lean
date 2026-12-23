import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-12-26 선고 97다28780 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1997-12-26_97다28780.md` (sha256 `ffb9f92882fcb278…`).
문장 대장: `docs/tort766/ledger/97다28780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C97Da28780

namespace I1

/-!
## 쟁점 97다28780-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s14] 원문: "이 사건 손해배상청구권의 단기소멸시효의 기산일을 1993. 4. 30.이라고 판단한 조치는 정당하고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일)을 말하는 구절이 없다. 법원은 단기시효의 기산일이 1993. 4. 30.이라는 원심 판단만 수긍했고, 그로부터 3년 안에 소가 제기되었다는 문장이 없어 ¬ ShortLapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고에 대하여 불법행위로 인한 손해배상을 구하는 원고들의 이 사건 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "단기소멸시효의 기산일을 1993. 4. 30.이라고 판단한 조치는 정당하고" -/
  a1 : w.knewOn 19930430
  /-- [s13] 원문: "1993. 4. 30. 노동부로부터 진폐요양급여대상자로 결정된 사실을 통지받게 됨으로써 비로소 위와 같은 중증의 진폐증에 이환되었다는 사실을 현실적이고도 구체적으로 인식하게 되었다고 봄이 상당하다" -/
  a2 : ∀ k, w.knewOn k → 19930430 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortRunOut w 19960430 := by
  intro ⟨_, k, hk, h⟩
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h (le_addYears_of_le (ha.a2 k hk) (by decide)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19930430 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨rfl, fun k hk => Nat.le_of_eq hk.symm⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C97Da28780
