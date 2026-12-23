import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1988-06-14 선고 87다카3093 (건물명도(본소),전세보증금반환(반소))

원문: precedent-kr `민사/대법원/대법원_1988-06-14_87다카3093.md` (sha256 `039e695b3e63f17a…`).
문장 대장: `docs/lease3/ledger/87다카3093.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C87DaKa3093

namespace I1

/-!
## 쟁점 87다카3093-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s13] 원문: "원심이 피고가 이 사건 건물에 입주하고 점유보조자인 피고의 가족이 주민등록을 마침으로써 그 임차권의 대항력을 취득하였다고 판단한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: family_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1981.12.5 이 사건 건물의 원소유자 소외 홍성원과 이 사건 건물 중 피고점유 부분에 관하여 임차보증금은 금 6,000,000원으로 하고 기간은 정함이 없이 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임차보증금은 금 6,000,000원으로 하고" -/
  f2 : w.deposit = some 6000000
  /-- [s8] 원문: "피고의 처, 자녀, 동생 등 가족과 함께 입주하였으나" -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [s8] 원문: "피고의 동생인 소외 이남기를 세대주로 하고 피고의 처인 소외 김말례와 자녀인 소외 김종태, 김선희를 그의 동거가족으로 하여 1981.12.17자로 이 사건 건물의 소재지에 주민등록 전입신고를 마쳤다가" -/
  f4 : w.registered = some 19811217
  /-- [s8] 원문: "이 사건 건물의 원소유자 소외 홍성원과" -/
  f5 : w.lessor = .owner

theorem holding (w : World) (hf : Findings w) : Perfected w := by
  obtain ⟨x, hx⟩ := hf.f3
  exact ⟨x + 19811217, x, 19811217, hx, hf.f4, by omega, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 6000000
    delivered := some 19811205
    registered := some 19811217 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C87DaKa3093
