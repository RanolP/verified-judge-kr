import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2026-01-22 선고 2023다285162 (손해배상(국)[5·18민주화운동 관련자 가족 고유의 위자료 청구권의 단기소멸시효 기산점이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-01-22_2023다285162.md` (sha256 `a14986682b0b25dd…`).
문장 대장: `docs/tort766/ledger/2023다285162.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2023Da285162

namespace I1

/-!
## 쟁점 2023다285162-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s95] 원문: "원고들 고유의 위자료 청구권에 관한 소멸시효는 완성되지 않았다"

**미증명** (rule_gap): 다수의견은 민법 제766조 제1항의 단기소멸시효에 민법 제166조 제1항도 적용되어 '손해 및 가해자를 안 날'에 더하여 '권리를 행사할 수 있는 때'(권리행사의 객관적·합리적 기대가능성)가 와야 시효가 진행한다는 법리(s55, s58-s59)로, 화해간주조항 때문에 위헌결정일인 2021. 5. 27.까지 권리를 행사할 수 없었고 그로부터 3년 안에 소를 제기했으므로 시효가 완성되지 않았다고 했다(s68, s92, s94, s95). Rules.lean의 ShortRunOut은 knewOn(안 날)부터 3년만 세고, 안 날 뒤에도 장애사유로 단기시효가 진행하지 않는다는 요건이 없다(rules_notes.md '규칙이 다루지 않는 것'의 제166조 제1항 기산점 다툼). 법원은 안 날 자체는 보상금 등 지급결정 무렵(1990. 12. 6., 1994. 5. 2.)일 수 있다고 보았으므로(s67 '인식할 수 있었다고 볼 수 있다', s68 '알았더라도'), '2021. 5. 27. 전에는 알지 못했다'는 knewOn 판단 전제를 둘 구절이 없고, 지급결정 무렵을 안 날로 넣으면 규칙으로는 법원과 반대로 ShortLapsed가 나온다. s67·s68은 가정적·완화된 표현이어서 knewOn 판단 전제로 옮기지 않았다. 장애 해소(s94)를 barLiftedOn으로 받아 DefenseBarred를 증명하는 것은 권리남용 법리(별개의견의 논거)이고 다수의견의 결론(시효 미완성)이 아니어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "국가배상을 구하는 이 사건 소를 제기하였다" -/
  f1 : w.basis = .tort
  /-- [s42] 원문: "2021. 11. 25. 국가배상을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20211125
  /-- [s91] 원문: "가해자로서 손해를 배상해야 할 국가가" -/
  f3 : w.debtor = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20211125 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2023Da285162
