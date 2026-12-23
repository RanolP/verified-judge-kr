import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-08-20 선고 2012다6035 (손해배상금)

원문: precedent-kr `민사/대법원/대법원_2014-08-20_2012다6035.md` (sha256 `85b3cac9b21c3250…`).
문장 대장: `docs/tort766/ledger/2012다6035.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da6035

namespace I3

/-!
## 쟁점 2012다6035-3 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s44] 원문: "이러한 원심의 판단은 위와 같은 법리에 기초한 것으로 보이고, 거기에 상표권 침해로 인한 손해배상채무의 소멸시효 기간 및 그 기산점에 관한 법리를 오해하거나 변론주의를 위반한 위법이 없다"

**미증명** (vocab_gap): 원심이 판단하고 대법원이 수긍한 것은 '소 제기일(2009. 12. 8.)부터 3년 전에 발생한 상표권 침해로 인한 손해배상청구권은 시효로 소멸하고 그 뒤 발생분은 소멸하지 않는다'는 것이다(s43, s44). 계속적 불법행위에서 날마다 새로 생기는 손해가 각 손해를 안 때부터 따로 진행한다는 법리(s42)를 옮길 어휘가 World에 없다(쟁점 하나가 기간으로 나뉜 손해 묶음이다. rules_notes '규칙이 다루지 않는 것'). 또 소멸한 부분에 대해 원고가 각 손해를 언제 알았는지(knewOn)를 날짜로 말하는 구절도 없어 Lapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "원고는 2009. 12. 8. 피고들을 상대로 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20091208
  /-- [s43] 원문: "상표권 침해로 인한 원고의 손해배상청구권" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20091208 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2012Da6035
