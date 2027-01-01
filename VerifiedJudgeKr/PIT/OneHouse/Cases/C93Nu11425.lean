import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-12-28 선고 93누11425 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-28_93누11425.md` (sha256 `5743843248eda8d9…`).
문장 대장: `docs/pit_onehouse/ledger/93누11425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu11425

namespace I1

/-!
## 쟁점 93누11425-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "소득세법시행령 제15조 제3항 단서에 의하여 주거용 부분 이외의 건물은 주택으로 볼 수 없다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그 후 1988. 12. 28. 원판시 별지 기재 이 사건 부동산을 소외 럭키증권 주식회사에 양도한 사실을 인정한 다음" -/
  f1 : w.transfer = some 19881228
  /-- [s7] 원문: "소득세법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제15조 제3항" -/
  f2 : w.decreeBefore = some 12564
  /-- [s9] 원문: "건물 본체의 전부와 별체의 상당부분은 병원용도인 상태에서 빈집으로 방치되어 있어서" -/
  f4 : w.partUse = some .business

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물은 그 양도 당시 주거용부분의 면적이 비주거용의 면적보다 작은 사실을 알 수 있으므로" -/
  a1 : ∃ d o, w.dwellingArea = some d ∧ w.otherArea = some o ∧ d < o

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MixedExcluded w := by
  obtain ⟨d, o, hd, ho, h⟩ := ha.a1
  exact ⟨Or.inr hf.f4, d, o, hd, ho, Nat.le_of_lt h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19881228
    decreeBefore := some 12564
    dwellingArea := some 1
    otherArea := some 2
    partUse := some .business }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨⟨1, 2, ?_, ?_, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누11425-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심으로서는 분할된 나머지 이 사건 건물의 양도 당시를 기준으로 그 이용실태를 심리확정하고 그에 따라 양도소득세 비과세대상인 1세대 1주택에 해당하는 여부를 판단하여야 할 것임에도 불구하고"

**미증명** (court_undetermined): 대법원은 1세대1주택 해당 여부를 비거주자가 된 때가 아니라 양도 당시를 기준으로 판단해야 한다고 하면서, 양도 당시의 이용실태를 심리확정하여 판단하라고 파기환송했다. 주거용 부분이 비과세되는지에 관한 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그 후 1988. 12. 28. 원판시 별지 기재 이 사건 부동산을 소외 럭키증권 주식회사에 양도한 사실을 인정한 다음" -/
  f1 : w.transfer = some 19881228
  /-- [s7] 원문: "소득세법시행령(1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제15조 제3항" -/
  f2 : w.decreeBefore = some 12564

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "세대전원이 해외이주함으로써 비거주자가 된 경우라고 보기는 어렵다고 할 것이고" -/
  a1 : w.emigrated = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19881228
    decreeBefore := some 12564 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C93Nu11425
