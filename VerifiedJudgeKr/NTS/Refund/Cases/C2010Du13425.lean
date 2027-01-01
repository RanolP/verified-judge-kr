import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2012-06-28 선고 2010두13425 (법인세 경정 거부 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-28_2010두13425.md` (sha256 `02d697dfe5770a15…`).
문장 대장: `docs/nts45/ledger/2010두13425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2010Du13425

namespace I1

/-!
## 쟁점 2010두13425-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "원고는 이 사건 거부처분 취소소송에서 그와 같은 주장을 새로이 할 수 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: new_plea
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고는 이 사건 거부처분 취소소송에서" -/
  f1 : w.refusalSuit = some true
  /-- [s16] 원문: "감액경정청구를 할 당시에 이 사건 이월결손금을 이 사건 할인차금 중 12,263,948,087원의 채무면제이익의 보전에 충당하여 달라는 주장을 하지 않았더라도" -/
  f2 : w.plea = some .notRaisedAtClaim
  /-- [s16] 원문: "원고가 2001 사업연도 법인세에 대한 감액경정청구를 할 당시에" -/
  f3 : w.taxYear = some 2001
  /-- [s16] 원문: "원고가 2001 사업연도 법인세에 대한 감액경정청구를 할 당시에" -/
  f4 : w.levy = .corporate
  /-- [s16] 원문: "원고가 2001 사업연도 법인세에 대한 감액경정청구를 할 당시에" -/
  f5 : w.subject = .tax

theorem holding (w : World) (hf : Findings w) : PleaOpen w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refusalSuit := some true
    plea := some .notRaisedAtClaim
    taxYear := some 2001
    levy := .corporate
    subject := .tax }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2010Du13425
