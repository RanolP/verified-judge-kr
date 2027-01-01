import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2016-03-24 선고 2013마1412 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2016-03-24_2013마1412.md` (sha256 `7b0f2610befe9f25…`).
문장 대장: `docs/prov288/ledger/2013마1412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2013Ma1412

namespace I1

/-!
## 쟁점 2013마1412-1 — 보정용

법원의 결론: 취소를 구할 이익이 있다
[s11] 원문: "이 사건 가압류결정에 대한 취소를 구할 이익이 있다"

**미증명** (no_facts): 규칙은 이 단계의 취소신청에 다른 특별한 사정(선행 경매신청의 취하 등, otherMoot)이 없으면 이익이 있다고 보는데, 그런 사정이 없다고 인정한 구절이 판결문에 없다. 침묵에서 끌어내지 않고 미증명으로 두었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 가압류가 위 법원 2013타경67268호 및 2014타경39703호 강제경매개시결정으로 인하여 본압류로 이행되었으나, 그 강제경매개시결정은 위 법원 2008타경31050호로 이미 강제경매가 개시된 이 사건 각 부동산에 대한 것이고 배당요구의 종기 이후의 이중경매신청에 의한 것" -/
  f1 : w.stage = some .mergedTooLate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.otherMoot → ¬ NoInterest w := by
  intro h
  simpa [NoInterest, hf.f1] using h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .mergedTooLate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013마1412-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s21] 원문: "제3호 사유에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: other_title
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "제3호 사유가 인정된다고 판단하였다" -/
  f1 : w.ground = some .noSuit
  /-- [s19] 원문: "위 법원은 2008. 5. 21. 청구채권의 내용 및 청구금액을 ‘공사대금 11억 원’으로 하는 이 사건 가압류결정을 하였으며, 이에 따라 같은 날 이 사건 각 부동산에 관하여 가압류등기가 마쳐진 사실" -/
  f2 : w.start = some (.executed 20080521)
  /-- [s21] 원문: "이 사건 가압류의 집행 후 3년 내인 2011. 2. 23. 집행권원에 해당하는 이 사건 공정증서를 취득하였고" -/
  f3 : w.action = some (.title 20110223)
  /-- [s19] 원문: "이 사건 가압류결정을 하였으며" -/
  f4 : w.form = some .decision

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 공정증서에 표시된 권리인 공사대금 3억 4,968만 원의 채권은 이 사건 가압류의 피보전권리와 청구기초의 동일성이 인정되므로" -/
  a1 : w.sameBasis

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.willUnclear → ¬ CancelGround w := by
  intro hc
  simp only [CancelGround, hf.f1]
  intro ⟨e, he, _, hp⟩
  simp only [StartsOn, hf.f2] at he
  subst he
  simp only [hf.f3] at hp
  rw [suitYears_three w (by decide) hf.f4] at hp
  rcases hp.1 with h | h | h
  · revert h; decide
  · exact h ha.a1
  · exact hc h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .noSuit
    start := some (.executed 20080521)
    action := some (.title 20110223)
    form := some .decision
    sameBasis := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2013Ma1412
