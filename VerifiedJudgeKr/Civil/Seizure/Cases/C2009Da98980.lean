import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2010-05-13 선고 2009다98980 (전부금)

원문: precedent-kr `민사/대법원/대법원_2010-05-13_2009다98980.md` (sha256 `14e040679e5882b5…`).
문장 대장: `docs/seiz246/ledger/2009다98980.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2009Da98980

namespace I1

/-!
## 쟁점 2009다98980-1 — 보정용

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s18] 원문: "더 심리한 후 이 사건 전부명령 송달 당시의 이 사건 신탁계약상의 이 사건 배당금교부채권액을 산정하여야 하는데도"

**미증명** (court_undetermined): 대법원은 경합 여부를 송달 당시 신탁계약상 장래 발생할 것이 상당히 기대되는 채권액을 기준으로 판단해야 한다고 하면서, 그 채권액을 더 심리해 산정하라고 파기환송했다. 경합 여부와 전부명령의 효력에 관한 결론은 내지 않았다. 원심이 기준으로 삼은 583,080,642원은 파기된 산정이라 채권액으로 옮기지 않았다. 전부명령의 본문 요건 가운데 송달·확정·피압류채권의 상태만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 전부명령은 2004. 9. 13. 피고에게 송달된 후" -/
  f1 : w.servedOn = some 20040913
  /-- [s8] 원문: "2004. 10. 1. 확정된 사실" -/
  f2 : w.final = some true
  /-- [s16] 원문: "이 사건 전부명령 송달 당시 이 사건 부동산이 매각되지 아니하여 그 액수가 확정되지 아니한 사실" -/
  f3 : w.claim = some .conditional
  /-- [s8] 원문: "중 청구금액에 이를 때까지의 금액" -/
  f4 : w.seizedWhole = some false
  /-- [s8] 원문: "원고는 2004. 9. 8. 청구금액을 500,000,000원으로 하여" -/
  f5 : w.seized = some 500000000
  /-- [s8] 원문: "고양시는 이 사건 전부명령 발령 이전인 2004. 3. 2. 소외 1의 지방세 체납액 141,470,740원을 청구금액으로 하여 이 사건 배당금교부채권을 압류하였고, 소외 4도 2004. 3. 13. 청구금액을 300,000,000원으로 하여 이 사건 배당금교부채권 중 위 청구금액 상당에 대하여 가압류결정을 받은 사실" -/
  f6 : w.rivals = [{ kind := .tax, amount := some 141470740 }, { kind := .provisional, whole := some false, amount := some 300000000 }]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.rectified = none
  /-- [s8] 원문: "채권압류 및 전부명령(이하 ‘이 사건 전부명령’이라고 한다)을 받았고" -/
  f8 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Perfected w := by
  exact ⟨hf.f8, Or.inl ⟨20040913, by simp [serviceDate, hf.f7, hf.f1]⟩, Or.inl hf.f2, Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 20040913
    final := some true
    claim := some .conditional
    seizedWhole := some false
    seized := some 500000000
    rivals := [{ kind := .tax, amount := some 141470740 }, { kind := .provisional, whole := some false, amount := some 300000000 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2009Da98980
