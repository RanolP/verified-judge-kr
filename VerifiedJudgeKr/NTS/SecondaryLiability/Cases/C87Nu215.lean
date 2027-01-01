import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-06-09 선고 87누215 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-09_87누215.md` (sha256 `d298a12748135b43…`).
문장 대장: `docs/nts39/ledger/87누215.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C87Nu215

namespace I1

/-!
## 쟁점 87누215-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s11] 원문: "원고들이 위 법이 정하는 제2차납세의무를 지는 과점주주가 아니라 고 판시한 조치에 주장하는 바와 같은 채증법칙을 어긴 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들이 그들이 소유하는 소외 매산건업주식회사의 주식 전부" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "이 사건 체납국세의 납세의무성립일 이전인 1982.7.12 원고들이 그들이 소유하는 소외 매산건업주식회사의 주식 전부와 경영권을 소외 홍 일장에게 양도한 사실" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .sold 19820712
  /-- [s11] 원문: "이 사건 체납국세의 납세의무성립일 이전인 1982.7.12" -/
  f3 : 19820712 < w.accrualDate

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_self_not_counted w ?_)
  intro x hx hs
  exact not_counts_of_sold w x _ (hf.f2 x hx hs) hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .sold 19820712 }]
    accrualDate := 19821231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C87Nu215
