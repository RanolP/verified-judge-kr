import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1993-09-14 선고 92누16249 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-14_92누16249.md` (sha256 `6cbe3b1bc6f8327b…`).
문장 대장: `docs/cit25/ledger/92누16249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C92Nu16249

namespace I3

/-!
## 쟁점 92누16249-3 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s16] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: advertised_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "예식장을 이용하는 고객이면 누구나에게" -/
  f1 : w.toPublicAtLarge = true
  /-- [s16] 원문: "신문광고시 이용고객을 확보할 목적으로 예식장을 이용하는 고객에게는 개업기념 사은품으로 벽시계를 증정한다는 내용의 문안도 써 넣은 사실" -/
  f2 : w.giftAdvertised = true

theorem holding (w : World) (hf : Findings w) : NotEntertainment w := by
  exact .advertisedGift hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toPublicAtLarge := true
    giftAdvertised := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Donation.Cases.C92Nu16249
