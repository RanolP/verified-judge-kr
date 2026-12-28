import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1997-08-29 선고 97누6032 (재직기간합산불승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-08-29_97누6032.md` (sha256 `31c82a2be34312dc…`).
문장 대장: `docs/opens65/ledger/97누6032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C97Nu6032

namespace I1

/-!
## 쟁점 97누6032-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s8] 원문: "이 사건 재직기간합산불승인처분이 위법이라고 볼 수 없는바"

**미증명** (rule_gap): 다툰 점은 병에게 전투종사기간 3배 계산을 적용하지 않는 군인연금법 제2조와 공무원연금법 제23조 제2항·제3항이 헌법 제11조의 평등권을 침해하는지다(s8). 규칙에는 그 법리가 없다. `enlistedCombatBonus`라는 분류값 하나로 `¬ Counted w`가 나오는 것은 정의를 펼친 것뿐이어서 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "병(兵)으로 참전하여 전투에 종사한 기간의 2배만큼이" -/
  f1 : w.service = some .enlistedCombatBonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .enlistedCombatBonus }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C97Nu6032
