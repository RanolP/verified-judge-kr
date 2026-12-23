import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2002-02-08 선고 2001두5255 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-02-08_2001두5255.md` (sha256 `5b69c7a5aab089bc…`).
문장 대장: `docs/inh13/ledger/2001두5255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2001Du5255

namespace I1

/-!
## 쟁점 2001두5255-1 — 보정용

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s9] 원문: "이 사건 예금계좌의 인출금과 관련하여 상속세 과세가액에 산입할 금액이 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: redeposit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제13조, 제15조 제1항 제1호" -/
  f1 : w.lawBefore = some 5582
  /-- [s9] 원문: "망인이 위 각 예금계좌에서 인출한 금액" -/
  f2 : w.source = .withdrawal
  /-- [s9] 원문: "이 사건 상속개시일로부터 역산하여 1년 이내에 망인이 위 각 예금계좌에서 인출한 금액 714,741,146원" -/
  f3 : w.amt1y = some 714741146
  /-- [s9] 원문: "입금된 금액 892,665,682원(인출금과 관계없이 별도로 조성된 금액임이 확인된 것을 공제한 금액이고" -/
  f4 : w.redeposit1y = some 892665682

theorem holding (w : World) (hf : Findings w) : ¬ Presumed w := by
  apply not_presumed_of_not_threshold
  intro h
  simp [ThresholdMet, Old0, Old1, Act97, Act2000, verIn, Net1, Net2, Net, hf.f1, hf.f2, hf.f3, hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5582
    source := .withdrawal
    amt1y := some 714741146
    redeposit1y := some 892665682 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2001Du5255
