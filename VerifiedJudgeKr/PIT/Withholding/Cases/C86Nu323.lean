import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1986-10-28 선고 86누323 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-10-28_86누323.md` (sha256 `5b1779a8b8b66b33…`).
문장 대장: `docs/pit127/ledger/86누323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C86Nu323

namespace I1

/-!
## 쟁점 86누323-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s18] 원문: "그 과세처분을 위법하다고 본 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: recipient_alive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고법인이 피고의 소득변동통지를 받기전인 1983.11.15에 이미 사망하였다" -/
  f1 : w.recipientDied = some 19831115
  /-- [s18] 원문: "원고법인이 피고의 소득변동통지를 받기전인 1983.11.15에 이미 사망" -/
  f2 : ∃ n, w.noticeReceived = some n ∧ 19831115 < n
  /-- [s18] 원문: "갑종근로소득세를 원천징수납부하지 아니한다 하여 이 사건 과세처분을 하였으나" -/
  f3 : w.collected = true

theorem holding (w : World) (hf : Findings w) : CollectionUnlawful w := by
  obtain ⟨n, h1, h2⟩ := hf.f2
  exact .recipientDead hf.f3 ⟨19831115, n, hf.f1, h1, h2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipientDied := some 19831115
    noticeReceived := some 19840724
    collected := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C86Nu323
