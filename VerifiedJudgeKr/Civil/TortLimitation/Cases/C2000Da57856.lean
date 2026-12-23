import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2001-04-24 선고 2000다57856 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2001-04-24_2000다57856.md` (sha256 `987c487942bba029…`).
문장 대장: `docs/tort766/ledger/2000다57856.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2000Da57856

namespace I1

/-!
## 쟁점 2000다57856-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s12] 원문: "이보다 긴 10년의 소멸시효를 규정한 민법 제766조 제2항은 예산회계법 제96조에서 말하는 '다른 법률의 규정'에 해당하지 아니한다고 할 것이므로(대법원 1967. 7. 4. 선고 67다751 판결, 2000. 4. 7. 선고 99다53742 판결 참조), 그와 반대되는 취지의 상고이유는 이유 없다"

**미증명** (no_facts): 법원은 국가·지방자치단체에 대한 손해배상청구권에 예산회계법 제96조의 5년이 적용된다는 법리(s12)만 말했다. 판결문에는 소 제기일을 말하는 문장이 없다(s17의 '소멸시효가 완성되지 아니한 1990. 7. 28.부터'에서 제소일을 거꾸로 셈하는 것은 추측이다). 또 이 사건 손해는 1981년(목포시)·1990년 1월(대한민국) 무렵부터 이어진 침수피해로, 날마다 따로 진행하는 계속적 불법행위의 손해를 기간으로 나눈 묶음인데 이를 옮길 어휘가 없다(rules_notes.md의 '규칙이 다루지 않는 것'). 그래서 Lapsed w를 끌어낼 수 없다. 채무자가 국가 또는 지방자치단체라는 사실에서 장기 기간이 5년이라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 침수피해가 피고 대한민국의 사후방지책임의 불이행과 피고 목포시의 영조물관리상의 하자로 인하여 발생하였다고 인정하고 위 피고들에게 연대하여 그 배상을 명한 원심의 판단" -/
  f1 : w.debtor = .state ∨ w.debtor = .localGov
  /-- [s17] 원문: "침수피해를 입힌 사실을 인정하고 소멸시효가 완성되지 아니한 1990. 7. 28.부터 1996년 1월경까지의 손해의 배상을 명함에 있어" -/
  f2 : w.basis = .tort

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : longYears w = 5 := by
  refine longYears_of_public_debtor w ?_
  intro h
  rcases hf.f1 with h1 | h1 <;> rw [h1] at h <;> cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2000Da57856
