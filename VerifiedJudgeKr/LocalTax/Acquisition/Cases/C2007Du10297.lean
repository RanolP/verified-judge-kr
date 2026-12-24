import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2007-08-23 선고 2007두10297 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-23_2007두10297.md` (sha256 `1fd106870c31a902…`).
문장 대장: `docs/acq7/ledger/2007두10297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2007Du10297

namespace I1

/-!
## 쟁점 2007두10297-1 — 보정용

법원의 결론: 성립하지 않는다
[s10] 원문: "이 사건 처분이 위법하다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: group_ratio
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "간주취득세 등을 부과한 이 사건 처분" -/
  f1 : w.subject = .shares
  /-- [s10] 원문: "여전히 70%로서" -/
  f2 : w.ratioBefore = 7000
  /-- [s10] 원문: "그 주식소유비율에 아무런 변동이 없으므로" -/
  f3 : w.ratioAfter = 7000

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
    ratioBefore := 7000
    ratioAfter := 7000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2007Du10297
