import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2011-06-30 선고 2008두18939 (조세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-30_2008두18939.md` (sha256 `d5caf6222329e6a8…`).
문장 대장: `docs/vat29/ledger/2008두18939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2008Du18939

namespace I1

/-!
## 쟁점 2008두18939-1 — 보정용

법원의 결론: 그 산정 방법은 위법하다
[s27] 원문: "이와 다른 취지에서 한 피고의 이 사건 부가가치세 및 법인세 부과처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: reversionIsRent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "그 사업기간(12년 내지 36년, 이하 ‘이 사건 사업기간’이라 한다)의 만료시점에 원고에게 휴게소 등을 무상으로 이전하기로 하는 내용의 협약을 체결한 다음 이 사건 각 사업시행자가 원고로부터 제공받은 토지 위에 휴게소 등을 신축하여 이를 운영한 사실" -/
  f1 : w.setting = .landLeaseWithReversion
  /-- [s23] 원문: "휴게소 등의 신축원가도 원고가 제공한 토지의 임대료에 포함된다고 보아 그 중 2001년 제1기 내지 2005년 제1기 부가가치세 과세기간에 대응하는 부분을 해당 과세기간의 과세표준에 합산하여 이 사건 부가가치세 부과처분을 하고" -/
  f2 : w.basis = .receivedValue
  /-- [s24] 원문: "2001년 제1기 내지 2005년 제1기" -/
  f3 : 20010101 ≤ w.date ∧ w.date ≤ 20050630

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
    date := 20010101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2008Du18939
