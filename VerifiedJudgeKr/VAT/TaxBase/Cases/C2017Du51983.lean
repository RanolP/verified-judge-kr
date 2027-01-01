import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2022-01-27 선고 2017두51983 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두51983.md` (sha256 `d2beebf3695c0703…`).
문장 대장: `docs/vat29/ledger/2017두51983.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2017Du51983

namespace I1

/-!
## 쟁점 2017두51983-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s18] 원문: "대가관계 및 부가가치세법상 시가의 개념에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (other): 기간 만료 뒤 건축물 소유권을 무상으로 넘겨받는 것이 토지 임대의 대가(후불 임대료)인지가 다툼이다. 그 대가관계 판단을 전제로 받으면 곧 결론이다.
-/

end I1

namespace I2

/-!
## 쟁점 2017두51983-2 — 검증용(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s40] 원문: "후불임대료에 관한 부가가치세 과세표준 산정방법에 관한 법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: reversionIsRent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "각각 건축물을 신축하여 일정한 기간 동안 사용하면서 매년 토지사용료를 지급하고 토지사용기간 만료 후에는 원고에게 해당 건축물의 소유권을 무상으로 이전하기로 하는 내용의 실시협약" -/
  f1 : w.setting = .landLeaseWithReversion
  /-- [s15] 원문: "이 사건 각 건축물의 시가를 감정평가한 금액을 전체 토지사용기간으로 안분한 금액" -/
  f2 : w.basis = .receivedValue
  /-- [s39] 원문: "2008년 제1기" -/
  f3 : 20080101 ≤ w.date ∧ w.date ≤ 20080630

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp only [MethodAllowed, hf.f1]
  intro h
  rcases h with h | h | ⟨_, h, _⟩
  · simp [hf.f2] at h
  · simp [hf.f2] at h
  · exact absurd (Nat.le_trans h hf.f3.2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .landLeaseWithReversion
    basis := .receivedValue
    date := 20080101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2017두51983-4 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s68] 원문: "부가가치세 과세표준과 법인세 익금에 가산한 부분은 적법하다"

**미증명** (other): 임차인이 쓴 골프장 조성비가 토지 가치를 늘려 임대의 대가가 되는지, 공사 완료 때 받은 것인지가 다툼이다. "자본적 지출이고 임대의 대가"라는 판단이 곧 결론이며, 그 구별을 푸는 규칙이 없다.
-/

end I4

end VJK.VAT.TaxBase.Cases.C2017Du51983
