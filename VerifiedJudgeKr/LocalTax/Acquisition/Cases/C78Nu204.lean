import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1978-09-26 선고 78누204 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1978-09-26_78누204.md` (sha256 `52b24482211d5186…`).
문장 대장: `docs/acq7/ledger/78누204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C78Nu204

namespace I1

/-!
## 쟁점 78누204-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s17] 원문: "본건 과세처분은 적법한 것이며"

이 판결이 스스로 세운 법리로 증명함: post_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "제16 광덕호 선박을 1975.12.27. 준공 취득한 후" -/
  f1 : w.subject = .newBuilding
  /-- [s7] 원문: "1975.12.27. 준공 취득한" -/
  f2 : w.usable
  /-- [s7] 원문: "폭풍으로 위 선박이 침몰되어 그가 멸실한 사실" -/
  f3 : w.postEvent = some .loss
  /-- [s7] 원문: "준공 취득한 후 그를 소유하다가 1976.12.17 동해상에서 폭풍으로 위 선박이 침몰되어" -/
  f4 : w.postAfter = some true
  /-- [s17] 원문: "원고는 1975.12.27 본건 선박을 원시취득하였다는 것이므로" -/
  f5 : w.builder

theorem holding (w : World) (hf : Findings w) : ¬ BuildingExcepted w → Liable w ∧ ClaimStands w := by
  intro he
  simp only [BuildingExcepted, not_or] at he
  refine ⟨?_, hf.f4, ?_⟩
  · simp only [Liable, hf.f1]
    exact ⟨Or.inl hf.f5, hf.f2, he.1, he.2.1⟩
  · simp only [hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding
    usable := True
    builder := True
    postEvent := some .loss
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C78Nu204
