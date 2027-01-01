import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1997-09-26 선고 96누18502 (토지대여료등부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-09-26_96누18502.md` (sha256 `56a6fc2c7c1a9573…`).
문장 대장: `docs/stateprop72/ledger/96누18502.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C96Nu18502

namespace I1

/-!
## 쟁점 96누18502-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s9] 원문: "피고가 국유재산법에 의하여 이 사건 부지가 국유이고 원고가 이를 무단 점유·사용한 것이라는 전제하에 한 이 사건 처분은 그 하자가 중대하고도 명백하여 무효라고 할 것이다"

**미증명** (vocab_gap): 순환: 다툰 점이 이 사건 부지가 여전히 국유인지, 원고가 무단으로 점유·사용했는지이다. 부지가 서울특별시에 원시적으로 귀속되었다는 구절은 도시계획법 제83조 제2항을 적용한 법원의 판단이어서, property = localOwned로 받으면 답을 값 필드로 바꿔 넣는 것이 된다. 바탕 사실(사업완료 통지, 관리 권한을 위임받은 사업소장이 사용하게 함)에서 소유권 귀속이나 사용 권원을 끌어낼 어휘와 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "국유재산법에 의하여" -/
  f1 : w.regime = .state
  /-- [s8] 원문: "원고로 하여금 계속 이 사건 운동장을 사용하도록 하여 온 사실" -/
  f2 : w.use = some .direct
  /-- [s8] 원문: "1994. 3. 1.부터 1995. 4. 17.까지의 변상금으로 금 118,103,760원의 부과처분" -/
  f3 : w.useFrom = some 19940301 ∧ w.useTo = some 19950417 ∧ w.levied = some 118103760 ∧ w.act = some .levySurcharge
  /-- [s8] 원문: "1995. 8. 23. 원고에게" -/
  f4 : w.levyDate = some 19950823

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .direct
    useFrom := some 19940301
    useTo := some 19950417
    levied := some 118103760
    act := some .levySurcharge
    levyDate := some 19950823 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C96Nu18502
