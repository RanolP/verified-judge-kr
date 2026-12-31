import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-08-19 선고 2010다43801 (건물퇴거)

원문: precedent-kr `민사/대법원/대법원_2010-08-19_2010다43801.md` (sha256 `f99c454a0c3fa1a4…`).
문장 대장: `docs/lease3/ledger/2010다43801.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da43801

namespace I1

/-!
## 쟁점 2010다43801-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s27] 원문: "피고들은 그 임차권이 대항력요건을 갖추고 있다고 하더라도 이를 들어 원고의 이 사건 퇴거청구에 대항할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: land_owner_not_third_party
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "소외인으로부터 이 사건 건물의 각 부분을 임차한 피고들" -/
  f1 : w.leased = true
  /-- [s21] 원문: "이 사건 토지가 임의경매절차를 통하여 원고에게 매각되는 바람에" -/
  f2 : w.rival = .landOwner
  /-- [s22] 원문: "원고는 소외인에 대한 소송에서 이 사건 건물의 철거와 그 대지의 인도를 명하는 확정판결을 얻었다" -/
  f3 : w.demolition = true

theorem holding (w : World) (hf : Findings w) : OppBarred w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f2, hf.f3⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .landOwner
    demolition := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da43801
