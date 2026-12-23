import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2012-10-25 선고 2011도6273 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2012-10-25_2011도6273.md` (sha256 `0112f3570b27e073…`).
문장 대장: `docs/traffic3/ledger/2011도6273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2011Do6273

namespace I1

/-!
## 쟁점 2011도6273-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s11] 원문: "이러한 형태의 보험은 피보험자의 교통사고로 인한 손해배상금의 전액보상을 요건으로 하는 특례법 제4조 제1, 2항에서 의미하는 보험 등에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: policy_by_driver, policy_full
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 가해차량은 무보험 차량이긴 하지만, 피고인이 별도로 현대해상화재보험 주식회사와 "피고인이 일상생활 중 우연한 사고로 타인의 신체장애 및 재물의 손해에 대해 부담하는 법률상 배상책임액을 1억 원의 한도 내에서 전액 배상"하는 내용의 무배당뉴현대하이종합보험(이하 ‘이 사건 보험’이라 한다)에 가입한 사실" -/
  f1 : w.policies = [{ kind := .personalLiability, limit := some 100000000 }]
  /-- [s9] 원문: "업무상 과실로 피해자를 들이받아 다발성타박상 등을 입게 한 이 사건 교통사고" -/
  f2 : w.charge = .injury

theorem holding (w : World) (hf : Findings w) : ¬ Insured w := by
  intro ⟨p, hp, hl, _⟩
  rw [hf.f1] at hp
  simp at hp
  subst hp
  simp at hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policies := [{ kind := .personalLiability, limit := some 100000000 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2011Do6273
