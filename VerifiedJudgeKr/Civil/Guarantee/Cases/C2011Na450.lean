import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 울산지방법원 2011-08-18 선고 2011나450 (보증채무금)

원문: precedent-kr `민사/하급심/울산지방법원_2011-08-18_2011나450.md` (sha256 `c496007227ab3159…`).
문장 대장: `docs/guar428/ledger/2011나450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2011Na450

namespace I1

/-!
## 쟁점 2011나450-1 — hold-out(사후 검증)

법원의 결론: 보증인 보호를 위한 특별법이 적용되지 않는다
[s25] 원문: "이 사건 연대보증에는 보증인보호법이 적용되지 아니하므로"

**미증명** (no_facts): 보증계약을 체결한 날을 말하는 구절이 없다. 사실 부분은 제1심판결을 인용했고 그 판결문이 자료에 없다. 법이 적용되지 않는다는 말에서 계약일을 되짚으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "병영토건의 원고에 대한 채무를 연대보증한 것이므로" -/
  f1 : w.personal = true
  /-- [s21] 원문: "원고의 병영토건에 대한 물품대금 채권" -/
  f2 : w.moneyDebt = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    personal := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2011Na450
