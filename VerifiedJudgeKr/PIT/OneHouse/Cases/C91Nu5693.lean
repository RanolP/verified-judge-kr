import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1991-09-24 선고 91누5693 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-09-24_91누5693.md` (sha256 `94d974352b8b7615…`).
문장 대장: `docs/pit_onehouse/ledger/91누5693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C91Nu5693

namespace I1

/-!
## 쟁점 91누5693-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s15] 원문: "토지의 양도로 인한 소득은 비과세소득이라고 할 수 없다고 판단한 것은 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: land_one_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4019
  /-- [m1] 원문: "동법시행령 (1988.8.25. 대통령령 제12509호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 12509
  /-- [s24] 원문: "원심이 이 사건 토지와 건물의 양도일이 1987.12.23.이라고 인정한 것도 수긍할 수 있고" -/
  f3 : w.transfer = some 19871223
  /-- [s15] 원문: "원고가 이 사건 토지는 취득하여 1년 이내에 양도한 것이므로" -/
  f4 : w.subject = .land
  /-- [s19] 원문: "원고는 1987.10.26. 이 사건 토지를 서울특별시로부터 매수하는 계약을 체결하고 계약금만 지급한 상태에서" -/
  f5 : ∃ a, w.landAcquired = some a ∧ 19871026 ≤ a

theorem holding (w : World) (hf : Findings w) : LandShort w := by
  obtain ⟨a, ha, hle⟩ := hf.f5
  refine ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], hf.f4, a, 19871223, ha, hf.f3, ?_⟩
  exact Nat.lt_of_lt_of_le (by decide) (Nat.add_le_add_right hle 10000)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    decreeBefore := some 12509
    transfer := some 19871223
    subject := .land
    landAcquired := some 19871223 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C91Nu5693
