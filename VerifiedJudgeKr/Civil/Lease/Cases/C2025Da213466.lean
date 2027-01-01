import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2026-01-08 선고 2025다213466 (보증금[임차인이 임차주택의 소유권을 취득한 경우 주택임대차의 대항력과 우선변제권이 상실되는지 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2026-01-08_2025다213466.md` (sha256 `ef878268e79a9dab…`).
문장 대장: `docs/lease3/ledger/2025다213466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2025Da213466

namespace I1

/-!
## 쟁점 2025다213466-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s24] 원문: "임차인 소외 1이 이 사건 주택의 소유권을 취득함으로써 대항력과 우선변제권을 상실하였으므로"

이 판결이 스스로 세운 법리로 증명함: owner_extinguishes
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임차하는 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f1 : w.leased = true
  /-- [s12] 원문: "지상 벽돌조 세멘와즙 2층 주택 중 1층 86.08㎡" -/
  f2 : w.premises = .dwelling
  /-- [s12] 원문: "소외 2로부터 소외 2 소유인" -/
  f3 : w.lessor = .owner
  /-- [s12] 원문: "임대차보증금 4억 5,000만 원" -/
  f4 : w.deposit = some 450000000
  /-- [s12] 원문: "서울 관악구" -/
  f5 : w.site = some .seoul
  /-- [s13] 원문: "소외 1은 2018. 4. 12. 이 사건 주택에 전입신고를 마치고" -/
  f6 : w.registered = some 20180412
  /-- [s13] 원문: "2018. 7. 2. 이 사건 임대차계약서에 확정일자를 받았다" -/
  f7 : w.fixedDate = some 20180702
  /-- [s18] 원문: "소외 1은 임대차기간 중인 2019. 12. 16. 이 사건 주택에 관하여 2019. 11. 4. 매매를 원인으로 한 소유권이전등기를 마쳤고" -/
  f8 : w.registrantOwned = some 20191216

theorem holding (w : World) (hf : Findings w) : OppBarred w ∧ PriBarred w := by
  have hb : OwnerExtinguished w := ⟨hf.f1, 20191216, 20180412, hf.f8, Or.inl hf.f6, by decide⟩
  exact ⟨Or.inr (Or.inl hb), Or.inr (Or.inr (Or.inl hb))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 450000000
    site := some .seoul
    registered := some 20180412
    fixedDate := some 20180702
    registrantOwned := some 20191216 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2025Da213466
