import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2004-12-10 선고 2004도5652 (정치자금에관한법률위반·범죄수익은닉의규제및처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2004-12-10_2004도5652.md` (sha256 `a8d25ba5578385a6…`).
문장 대장: `docs/confisc48/ledger/2004도5652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2004Do5652

namespace I1

/-!
## 쟁점 2004도5652-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s39] 원문: "피고인으로부터 위 1억 원만을 추징하였는바, 앞서 본 법리와 기록에 의하여 살펴보면, 이러한 원심의 조치도 옳은 것으로 수긍이 가고"

**미증명** (vocab_gap): 추징의 근거가 구 정치자금에관한법률 제30조 제3항이라 `Basis`에 없다. 범죄수익은닉규제법의 몰수·추징도 언급하지만 어느 몫에 어느 조항을 적용했는지는 적지 않는다. 또 당에 귀속되었다는 원심의 판단은 검사가 다툰 결론이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 채권을 정치자금법에 정하지 아니한 방법으로 받은 사실을 알 수 있으므로" -/
  f1 : w.link = some .acquired
  /-- [s16] 원문: "위 채권을 정치자금법에 정하지 아니한 방법으로 받은 사실을 알 수 있으므로" -/
  f2 : w.side = some .taker
  /-- [s31] 원문: "위 채권을 현금 등으로 할인한 다음" -/
  f3 : w.state = some .gone
  /-- [s17] 원문: "이 부분 범죄사실을 유죄로 인정한 결론에 있어서는 정당하고" -/
  f4 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    link := some .acquired
    side := some .taker
    state := some .gone
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2004Do5652
