import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2015-06-11 선고 2013다40476 (추심금)

원문: precedent-kr `민사/대법원/대법원_2015-06-11_2013다40476.md` (sha256 `717878e714ac1904…`).
원심: 서울중앙지방법원 2013-04-24 선고 2013나64, precedent-kr `민사/하급심/서울중앙지방법원_2013-04-24_2013나64.md` (sha256 `f30b11a0385e1c44…`).
문장 대장: `docs/seiz246/ledger/2013다40476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Da40476

namespace I1

/-!
## 쟁점 2013다40476-1 — 검증용(사후 검증)

법원의 결론: 압류금지채권이 아니라는 증명이 없는 부분의 추심금 청구는 받아들여지지 않는다
[s12] 원문: "추심 대상 채권이 압류금지채권에 해당하지 않는다는 점을 증명하지 못하였다는 이유를 들어 원고의 청구를 기각한 원심판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: excess_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울중앙지방법원 2013-04-24 선고 2013나64 · a14] 원문: "원고는 아래 표와 같이 채무자들의 제3채무자 피고에 대한 예금채권에 대하여 압류·추심명령을 받았다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a16) 상고이유는 증명책임과 부적법한 주장(s14)뿐이다. -/
  f1 : w.order = some .collect
  /-- [원심 서울중앙지방법원 2013-04-24 선고 2013나64 · a14] 원문: "원고는 아래 표와 같이 채무자들의 제3채무자 피고에 대한 예금채권에 대하여 압류·추심명령을 받았다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a16) 상고이유는 증명책임과 부적법한 주장(s14)뿐이다. -/
  f2 : w.kind = some .deposit
  /-- [s12] 원문: "원고가 추심 대상 채권이 압류금지채권에 해당하지 않는다는 점을 증명하지 못하였다" -/
  f3 : w.excessUnproven = some true

theorem holding (w : World) (hf : Findings w) : CollectionDismissed w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect
    kind := some .deposit
    excessUnproven := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Da40476
