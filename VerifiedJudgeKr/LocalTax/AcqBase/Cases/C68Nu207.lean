import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1969-12-09 선고 68누207 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1969-12-09_68누207.md` (sha256 `e570b8c5a2058739…`).
문장 대장: `docs/acq10/ledger/68누207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C68Nu207

namespace I1

/-!
## 쟁점 68누207-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s8] 원문: "같은 견해를 전제로 한 원판결판단은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 처분이 과세표준으로 삼은 가액의 종류를 말하는 인정사실 문장이 없다(사실상의 취득가격이 조사·확인되었더라도 초과 부분에 과세할 수 없다는 일반론만 있다). 국가 등으로부터의 취득·수입·공매가 아니라는 구절도 없어 제5항 사유가 없다는 것도 끌어낼 수 없다. 신고가 없어 제2항으로는 시가표준액에 의한다는 점과, 취득일로 보아 1966. 8. 3. 이후에 생긴 사유들은 적용되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s8] 원문: "원고는 1965.3에 이사건토지의 소유권을 취득하고, 같은 해 3.30에 위 토지 위의 이 사건 건물을 신축하여 그 소유권을 취득하였으나" -/
  f2 : 19650301 ≤ w.acqDate ∧ w.acqDate ≤ 19650331
  /-- [s8] 원문: "피고에게 위 건물과 토지의 취득신고를 하지 아니한 사실" -/
  f3 : w.filed = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldRegime w ∧ Para2Base w .standard ∧ ¬ GroundMet w .corpAcquirer ∧ ¬ GroundMet w .judgment ∧ ¬ GroundMet w .corpBooks ∧ ¬ GroundMet w .deed ∧ ¬ GroundMet w .report := by
  have hd := hf.f2
  have key : ∀ a d, 19660803 ≤ d → ¬ lawOn w a d := by
    intro a d hle h
    simp only [lawOn, hf.f1] at h
    exact absurd (Nat.le_trans (Nat.le_trans hle h) hd.2) (by decide)
  refine ⟨?_, Or.inl hf.f3, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [OldRegime, lawOff, hf.f1]
    exact Nat.lt_of_le_of_lt hd.2 (by decide)
  · exact fun h => key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1
  · intro h
    rcases h with h | h | h <;> exact key _ _ (by decide) h.1
  · exact fun h => key _ _ (by decide) h.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19650330
    filed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C68Nu207
