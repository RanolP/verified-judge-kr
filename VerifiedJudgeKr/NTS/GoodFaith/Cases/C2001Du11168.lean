import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-07-26 선고 2001두11168 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-26_2001두11168.md` (sha256 `44dc892528bdcfb6…`).
문장 대장: `docs/nts15/ledger/2001두11168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du11168

namespace I1

/-!
## 쟁점 2001두11168-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s11] 원문: "같은 취지의 원심 판단은 정당한 것으로 수긍되고"

이 판결이 스스로 세운 법리로 증명함: transfer_event
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 부동산의 양도로 인한 특별부가세" -/
  f1 : w.tax = some .landSurtax
  /-- [s10] 원문: "원고가 이 사건 부동산을 양도할 당시 시행되고 있던 4차 개정법" -/
  f2 : ∀ c e : Date, w.eventDate = some c → w.effectiveFrom = some e → e ≤ c

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  refine no_retro_of_order w (fun c e hc he => ?_)
  simp [completion, hf.f1, Tax.kind] at hc
  exact hf.f2 c e hc he

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .landSurtax }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du11168
