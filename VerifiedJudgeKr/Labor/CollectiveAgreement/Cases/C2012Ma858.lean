import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2012-11-12 선고 2012마858 (가처분이의)

원문: precedent-kr `민사/대법원/대법원_2012-11-12_2012마858.md` (sha256 `98b8b9f42bd53e94…`).
문장 대장: `docs/cba32/ledger/2012마858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Ma858

namespace I1

/-!
## 쟁점 2012마858-1 — 보정용

법원의 결론: 단일화 절차 없이 기존의 단체교섭을 계속할 수 있다
[s16] 원문: "법 부칙 제4조에 따라 2011. 7. 1. 이후에도 교섭당사자로서의 지위가 계속 유지된다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: transition_talks
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "채권자는 2010. 3.경부터 채무자를 상대로 단체교섭을 진행하였으나" -/
  f1 : ∃ a, w.talksFrom = some a ∧ a / 10000 = 2010

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "채권자는 2011. 7. 1. 당시 단체교섭 중인 노동조합으로서" -/
  a1 : ∃ b, w.talksThrough = some b ∧ 20110701 ≤ b

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TalksKept w := by
  obtain ⟨a, ha1, ha2⟩ := hf.f1
  obtain ⟨b, hb1, hb2⟩ := ha.a1
  have h : ∀ n : Nat, n / 10000 = 2010 → n ≤ 20110701 := by omega
  exact ⟨a, b, ha1, hb1, h a ha2, hb2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    talksFrom := some 20100301
    talksThrough := some 20110701 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2012Ma858
