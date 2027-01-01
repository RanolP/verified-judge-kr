import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2016-11-24 선고 2014두41534 (공무원연금급여재심위원회결정취소의소)

원문: precedent-kr `일반행정/대법원/대법원_2016-11-24_2014두41534.md` (sha256 `7f6a2ad6f1fe2b68…`).
원심: 서울고등법원 2014-08-26 선고 2014누41031, precedent-kr `일반행정/하급심/서울고등법원_2014-08-26_2014누41031.md` (sha256 `c76efb795d6b0bc2…`).
제1심: 서울행정법원 2013-12-12 선고 2013구합57334, precedent-kr `일반행정/하급심/서울행정법원_2013-12-12_2013구합57334.md` (sha256 `424f24462f58dbcc…`).
문장 대장: `docs/opens65/ledger/2014두41534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2014Du41534

namespace I1

/-!
## 쟁점 2014두41534-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s17] 원문: "상이연금 수급자인 원고에 대하여도 공무원연금법 제23조 제2항이 적용된다고 보아 이를 전제로 이 사건 처분이 위법하다고 판단하였으니, 이러한 원심의 판단에는 공무원연금법 제23조 제2항의 적용범위에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: injury_pensioner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2013-12-12 선고 2013구합57334 · b10] 원문: "군 복무기간에 대한 재직기간 합산신청을 하였다"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없는 사실이다. 원심이 제1심 이유를 그대로 인용했고(a13) 대법원은 합산 규정의 적용범위만 달리 보았다. -/
  f1 : w.service = some .prior
  /-- [제1심 서울행정법원 2013-12-12 선고 2013구합57334 · b9] 원문: "공무상 질병으로 전역하였고, 상이연금의 수급자로 결정되었다"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없는 사실이다. 원심이 제1심 이유를 그대로 인용했고(a13) 대법원은 합산 규정의 적용범위만 달리 보았다. -/
  f2 : w.priorBenefit = some .injuryPension
  /-- [제1심 서울행정법원 2013-12-12 선고 2013구합57334 · b10] 원문: "2012. 12. 11. 피고에게 군 복무기간에 대한 재직기간 합산신청을 하였다"
  상급심에서 파기·배척되지 않음: 다툼 없는 사실이고 대법원이 달리 보지 않았다. 원심이 제1심 이유를 인용했다(a13). -/
  f3 : w.appliedOn = some 20121211

theorem holding (w : World) (hf : Findings w) : ¬ w.injurySpecial → ¬ Counted w := by
  intro hsp h
  simp only [Counted, hf.f1, PriorCounted, hf.f2] at h
  obtain ⟨_, b, hb, hn⟩ := h
  cases hb
  exact hsp (hn rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    priorBenefit := some .injuryPension
    appliedOn := some 20121211 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2014Du41534
