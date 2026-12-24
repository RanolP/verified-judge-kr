import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2004-02-27 선고 2002두1144 (취득세등과세처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-27_2002두1144.md` (sha256 `8730da15b2c75861…`).
문장 대장: `docs/acq7/ledger/2002두1144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2002Du1144

namespace I1

/-!
## 쟁점 2002두1144-1 — 보정용

법원의 결론: 성립하지 않는다
[s8] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: group_ratio
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고에게 간주취득세 등을 부과한 이 사건 처분" -/
  f1 : w.subject = .shares
  /-- [s7] 원문: "과점주주의 주식소유비율은 원고의 주식인수 전·후를 불문하고 여전히 100%" -/
  f2 : w.ratioBefore = 10000
  /-- [s7] 원문: "그 주식소유비율에도 아무런 변동이 없으므로" -/
  f3 : w.ratioAfter = 10000

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  intro h; unfold Liable at h; rw [hf.f1] at h; obtain ⟨-, -, -, -, hi, -⟩ := h
  unfold Increased Majority at hi; rw [hf.f2, hf.f3] at hi
  rcases hi.2 with hi | hi
  · split at hi <;> omega
  · omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    ratioBefore := 10000
    ratioAfter := 10000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2002Du1144
