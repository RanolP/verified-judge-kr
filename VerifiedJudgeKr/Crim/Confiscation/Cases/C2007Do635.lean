import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-11-30 선고 2007도635 (음반·비디오물및게임물에관한법률위반·사행행위등규제및처벌특례법위반)

원문: precedent-kr `형사/대법원/대법원_2007-11-30_2007도635.md` (sha256 `d4d9fa71f383a664…`).
문장 대장: `docs/confisc48/ledger/2007도635.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do635

namespace I1

/-!
## 쟁점 2007도635-1 — 보정용

법원의 결론: 명한 추징액이 틀렸다
[s21] 원문: "실질적으로 귀속된 이익금을 밝히지 아니한 채 피고인으로부터 4억 3,750만 원 전액을 추징한 원심판결에는"

**미증명** (vocab_gap): 4억 3,750만 원에 공소외인의 몫이 들어 있다는 사실은 있으나 피고인의 몫이 얼마인지, 알 수 없는 것인지는 이 법원이 정하지 않고 심리하라고 했다. `split`은 몫이 밝혀졌거나(known) 알 수 없거나(unknown) 둘 중 하나로만 적을 수 있어 "다른 사람의 몫이 들어 있으나 아직 밝히지 않았다"를 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "수익금으로 나누어 가진 4억 3,750만 원" -/
  f1 : w.total = some 437500000
  /-- [s20] 원문: "공소외인의 몫이 포함되어 있음을 알 수 있는바" -/
  f2 : w.split ≠ some .sole
  /-- [s21] 원문: "피고인으로부터 4억 3,750만 원 전액을 추징한 원심판결" -/
  f3 : w.ordered = some 437500000
  /-- [m7] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조 제1호 [별표] 제7호" -/
  f4 : w.basis = .poca

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    total := some 437500000
    split := some (.unknown 2)
    ordered := some 437500000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do635
