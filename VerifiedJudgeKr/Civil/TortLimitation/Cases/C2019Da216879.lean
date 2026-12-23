import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-11-30 선고 2019다216879 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-11-30_2019다216879.md` (sha256 `c7a1beedecdb0c40…`).
문장 대장: `docs/tort766/ledger/2019다216879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da216879

namespace I1

/-!
## 쟁점 2019다216879-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s25] 원문: "이 사건 위헌결정의 효력에 의하여 민법 제166조 제1항, 제766조 제2항, 구 회계법 제32조에 따른 장기소멸시효가 적용되지 아니하며"

**미증명** (no_facts): LongExcluded w에는 과거사정리법 제3호 사건 해당(판단 구절 있음, a1) 말고도 위헌결정 당시(2018. 8. 30.) 소송이 법원에 계속 중이었다는 사실(pendingAtUnconst)이 필요한데, 이를 말하는 인정사실 문장이 없다. 소 제기일(2017. 2. 10.)만 있고, 결정 당시 계속 여부는 원심판결 선고일(당사자 표시란의 절차 문장)에서 미루어야 한다. '이 사건 위헌결정의 효력에 의하여'라는 구절은 결론 문장 자체의 일부여서 unconstApplies 판단 전제로 받지 않았다(받으면 결론을 그대로 전제하는 셈이 된다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 소속 육군 제11사단 9연대 3대대 병력" -/
  f1 : w.debtor = .state
  /-- [s21] 원문: "2017. 2. 10. 거창사건으로 사망한 망 소외 2와 망 소외 3의 유족이라고 주장하면서 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20170210

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "원고들의 이 사건 손해배상청구는 과거사정리법 제2조 제1항 제3호가 정하는 민간인 집단 희생사건에서 공무원의 위법한 직무집행으로 인하여 입은 손해에 대한 국가배상청구" -/
  a1 : w.pastHistory34

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20170210
    pastHistory34 := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da216879
