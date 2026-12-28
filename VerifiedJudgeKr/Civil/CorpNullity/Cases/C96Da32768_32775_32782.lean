import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1996-12-23 선고 96다32768_32775_32782 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1996-12-23_96다32768_32775_32782.md` (sha256 `754a0022ad0b7f15…`).
문장 대장: `docs/corpnull429/ledger/96다32768_32775_32782.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C96Da32768_32775_32782

namespace I1

/-!
## 쟁점 96다32768_32775_32782-1 — 검증용(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s17] 원문: "명의개서를 하지 아니한 원고에 대하여 주주총회소집통지를 하지 아니하였다고 하여 주주총회결의에 절차상의 하자가 있다고 할 수 없다"

**미증명** (no_facts): 행사할 수 없다는 결론에는 명의개서 청구가 부당하게 거절되지 않았다는 점이 필요하다. 판결문은 원고가 요구했고 회사가 불응했다고 하더라도라고 가정하면서, 그것이 결의의 무효·부존재 사유는 아니라고만 했다(s18). 거절이 부당하지 않았다고 말한 구절은 없고, 거절이 정당했는지는 다툰 점이기도 하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "명의개서를 하지 아니한 원고" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96다32768_32775_32782-2 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주다
[s14] 원문: "소외 2가 위 주식양수 당시 10,544주에 대한 주권을 교부받았다고 봄이 상당하므로"

**미증명** (no_facts): 순환: 양수인이 10,544주의 주권을 교부받았는지가 바로 상고이유로 다툰 점이고(s14), 법원은 회사가 주권을 증거로 낸 점에서 교부받았다고 봄이 상당하다고 결론지었다. delivered를 전제로 받으면 다툰 결론을 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "27,500주를 소외 2에게 양도한다."는 내용의 주식양도증을 작성하여 준 사실이 인정되므로" -/
  f1 : w.transferMade = some true
  /-- [s13] 원문: "1988. 10. 21. 소외 2에게" -/
  f2 : w.transferOn = some 19881021

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    transferOn := some 19881021 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C96Da32768_32775_32782
