import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2009-11-26 선고 2008두11310 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2008두11310.md` (sha256 `15ca61367b02bccf…`).
문장 대장: `docs/pit_onehouse/ledger/2008두11310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008Du11310

namespace I1

/-!
## 쟁점 2008두11310-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s12] 원문: "이 사건 아파트의 양도에 대하여 1세대 1주택 양도소득세 비과세 규정을 적용하였으니, 이러한 원심판결에는 1세대 1주택 양도소득세 비과세에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: dwelling_structure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2006. 3. 20. 이 사건 아파트를 타에 양도한 사실" -/
  f1 : w.transfer = some 20060320
  /-- [s9] 원문: "원고가 이 사건 아파트를 양도할 당시 보유하고 있던 이 사건 재건축아파트" -/
  f2 : w.others = [{ kind := .building }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 재건축아파트는 이 사건 아파트 양도 당시 소득세법 제89조 제1항 제3호의 ‘주택’에 해당한다고 봄이 상당하다" -/
  a1 : w.dwelling { kind := .building }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { kind := .building }
  · refine ⟨by simp [hf.f2], ?_, ?_⟩
    · refine ⟨Or.inl rfl, ?_, ?_⟩
      · simpa [IsHouse] using ha.a1
      · simp [Holding.heldAt]
    · intro o' ho' _
      simpa [hf.f2] using ho'
  · simp [TempOk, SpecialOk, MarriageOk, MergeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20060320
    others := [{ kind := .building }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2008Du11310
