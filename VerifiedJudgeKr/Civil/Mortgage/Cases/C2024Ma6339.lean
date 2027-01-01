import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2024-08-19 선고 2024마6339 (부동산임의경매[임의경매절차에서 저당권의 피담보채권 양도의 대항요건에 대한 증명책임이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-08-19_2024마6339.md` (sha256 `96c5b85f822d4d79…`).
문장 대장: `docs/mort360/ledger/2024마6339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2024Ma6339

namespace I1

/-!
## 쟁점 2024마6339-1 — 검증용(사후 검증)

법원의 결론: 실행절차에서 채무자가 다투면 양수인이 대항요건을 증명해야 한다
[s20] 원문: "임의경매를 신청한 △△△공사는 채권양도의 대항요건을 갖추었음을 증명하여야 한다"

이 판결이 스스로 세운 법리로 증명함: notice_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "확정채권양도를 원인으로 이 사건 근저당권 이전의 부기등기를 마쳤다" -/
  f1 : w.claimAssigned = some true
  /-- [s12] 원문: "이 사건 근저당권의 피담보채권이 △△△공사로 양도되었다는 통지를 받지 못하였으므로 △△△공사는 임의경매를 신청할 자격이 없다고 주장하면서" -/
  f2 : w.debtorObjects = some true

theorem holding (w : World) (hf : Findings w) : AssigneeMustProveNotice w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimAssigned := some true
    debtorObjects := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024마6339-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "△△△공사가 채권양도의 대항요건을 갖추었는지 심리·판단하지 아니하고"

**미증명** (court_undetermined): 대항요건을 갖추었는지 원심이 심리·판단하지 않았다는 이유로 파기환송했다. 통지·승낙의 인정사실이 없다(통지를 받지 못했다는 것은 채무자의 주장이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "확정채권양도를 원인으로 이 사건 근저당권 이전의 부기등기를 마쳤다" -/
  f1 : w.transferRegistered = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2024Ma6339
