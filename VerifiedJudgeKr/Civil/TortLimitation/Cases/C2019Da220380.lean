import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-05-14 선고 2019다220380 (소유권이전등기등)

원문: precedent-kr `민사/대법원/대법원_2020-05-14_2019다220380.md` (sha256 `b2a87545e54cd8f6…`).
문장 대장: `docs/tort766/ledger/2019다220380.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da220380

namespace I1

/-!
## 쟁점 2019다220380-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s19] 원문: "이 사건 위헌결정의 효력에 따라 원고들의 손해배상청구권에 대해서는 민법 제766조 제2항이나 구 예산회계법 제96조 제2항이 적용되지 않는다"

**미증명** (no_facts): LongExcluded w에는 과거사정리법 제4호 사건 해당(판단 구절 있음, a1) 말고도 위헌결정 당시(2018. 8. 30.) 소송이 법원에 계속 중이었다는 사실(pendingAtUnconst)이 필요한데, 판결문에 소 제기일도 결정 당시 계속 중이었다는 문장도 없다(원심판결 선고일은 절차 문장에만 있다). '이 사건 위헌결정의 효력에 따라'라는 구절은 결론 문장 자체여서 unconstApplies 판단 전제로 받지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건·조작의혹사건에서 공무원의 위법한 직무집행으로 입은 재산상 손해에 대한 국가배상청구에 해당한다" -/
  a1 : w.pastHistory34

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pastHistory34 := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da220380
