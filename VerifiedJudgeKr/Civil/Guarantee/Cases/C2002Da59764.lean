import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2005-08-19 선고 2002다59764 (보증채무금)

원문: precedent-kr `민사/대법원/대법원_2005-08-19_2002다59764.md` (sha256 `c5b0178b58d4ac97…`).
문장 대장: `docs/guar428/ledger/2002다59764.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2002Da59764

namespace I1

/-!
## 쟁점 2002다59764-1 — 검증용(사후 검증)

법원의 결론: 보증기간이 끝난 뒤에 생긴 주채무여서 보증책임이 없다
[s23] 원문: "제1심공동피고 회사의 채무불이행이 위 보증서의 보증기간 내에 발생한 것으로 볼 수 없다고 판단한 것은 이러한 법리에 기한 것으로서 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 2 건설공제조합으로부터 1997. 3. 21. 보증금액을 727,844,590원으로" -/
  f1 : w.mutualGuarantee = true
  /-- [s11] 원문: "보증기간을 1997. 3. 20.부터 1998. 1. 18.까지로" -/
  f2 : w.periodAgreed = true
  /-- [s11] 원문: "보증기간을 1997. 3. 20.부터 1998. 1. 18.까지로" -/
  f3 : w.periodEnd = 19980118
  /-- [s11] 원문: "보증기간 종료 이후의 보증사고에 대하여는 보증책임을 부담하지 아니한다는 특기사항이 붙은 계약보증서" -/
  f4 : w.accidentInPeriod = true
  /-- [s11] 원문: "당초의 공사기한인 1997. 11. 19.에 이르러 이 사건 도급계약의 내용 중 건축면적과 연면적을 다소 증가시킴과 동시에 공사기한을 1998. 5. 20.까지로 연장" -/
  f5 : w.dueExtendedTo = some 19980520

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 채무불이행은 제1심공동피고 회사가 최종 부도처리되어 연장된 공사기한까지 완공할 가능성이 없음이 명백해진 시점인 1998. 1. 24.에 발생한 것으로 보아야 할 것이므로" -/
  a1 : w.defaultOn = some 19980124

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExtendedDueOutside w ∧ DefaultAfterPeriod w := by
  exact ⟨⟨hf.f1, hf.f2, hf.f4, 19980520, hf.f5, by rw [hf.f3]; decide⟩, hf.f2, hf.f4, 19980124, ha.a1, by rw [hf.f3]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mutualGuarantee := true
    periodAgreed := true
    periodEnd := 19980118
    accidentInPeriod := true
    dueExtendedTo := some 19980520
    defaultOn := some 19980124 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2002Da59764
