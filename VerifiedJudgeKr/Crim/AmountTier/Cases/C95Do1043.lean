import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1996-07-12 선고 95도1043 (특정경제범죄가중처벌등에관한법률위반(업무상배임)·상호신용금고법위반)

원문: precedent-kr `형사/대법원/대법원_1996-07-12_95도1043.md` (sha256 `a92fca6a0f31cf71…`).
문장 대장: `docs/agg3/ledger/95도1043.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C95Do1043

namespace I1

/-!
## 쟁점 95도1043-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s14] 원문: "같은 취지의 원심의 판단도 정당하고"

**미증명** (no_facts): 대출금 액수("판시 금원"이라고만 함), 대출일, 대출이 하나인지 여럿인지를 말하는 구절이 없고 제3조의 몇 호를 적용했는지도 적지 않아 AmountIs와 Applies를 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "특정경제범죄가중처벌등에관한법률 제3조" -/
  f1 : w.law = .property
  /-- [s9] 원문: "판시 업무상배임죄" -/
  f2 : w.base = some .breach
  /-- [s5] 원문: "1995. 4. 12. 선고" -/
  f3 : w.lowerOn = some 19950412

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인에게 판시 업무상배임죄의 범의가 인정된다고 본 원심의 조처를 수긍할 수 있고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 19950412
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C95Do1043
