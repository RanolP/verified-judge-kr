import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-08-19 선고 2019다297137 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-08-19_2019다297137.md` (sha256 `325d0f43a0e9a655…`).
문장 대장: `docs/tort766/ledger/2019다297137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da297137

namespace I1

/-!
## 쟁점 2019다297137-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s37] 원문: "원심은 이와 마찬가지 이유에서 피고의 소멸시효 항변을 배척하였다"

**미증명** (no_facts): 판결문에 이 사건 소 제기일(권리행사일)을 적은 문장이 없다. 장기시효의 기산점이 2016. 6. 7.경이라는 판단(s29)은 있으나 ¬ LongLapsed w를 끌어내려면 w.claimDate가 필요하다. 선고일에서 소 제기일을 짐작하지 않았다. 법원은 민법 제766조 제3항(MinorTolled)을 적용하지 않았고 성년이 된 날도 판결문에 없다(생년월일 생략).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "피고는 4회에 걸쳐 만 10세 내지 11세에 불과한 원고를 강간하였다" -/
  f1 : w.minorSexual = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "원고가 2016. 6. 7.경 전문가로부터 성범죄로 인한 외상 후 스트레스 장애가 발현되었다는 진단을 받은 때 비로소 이 사건 불법행위로 인한 외상 후 스트레스 장애라는 손해 발생이 현실적인 것이 되었고, 이때부터 민법 제766조 제2항에 의한 소멸시효가 진행된다고 보는 것이 타당하다" -/
  a1 : ∃ t, w.tortOn t ∧ 20160601 ≤ t ∧ t ≤ 20160630
  /-- [s29] 원문: "2016. 6. 7.경 전문가로부터 성범죄로 인한 외상 후 스트레스 장애가 발현되었다는 진단을 받은 때 비로소 이 사건 불법행위로 인한 외상 후 스트레스 장애라는 손해 발생이 현실적인 것이 되었고" -/
  a2 : ∀ t, w.tortOn t → 20160601 ≤ t

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    minorSexual := true
    tortOn := fun t => t = 20160607 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨by simp [model, World.base]⟩, ⟨⟨20160607, by simp [model, World.base], by decide, by decide⟩, ?_⟩⟩
  intro t ht
  obtain rfl : t = 20160607 := ht
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2019Da297137
