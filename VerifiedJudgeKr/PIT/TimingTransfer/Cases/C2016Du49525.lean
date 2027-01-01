import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2019-06-27 선고 2016두49525 (법인세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2019-06-27_2016두49525.md` (sha256 `ac4432d956207218…`).
문장 대장: `docs/pit39/ledger/2016두49525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2016Du49525

namespace I2

/-!
## 쟁점 2016두49525-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s27] 원문: "법리를 오해한 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고는 2012. 4. 5. 임시주주총회를 개최하여 양도주주들로부터 취득한 이 사건 주식을 소각하기로 결의한" -/
  f2 : w.resolved = some 20120405
  /-- [s25] 원문: "위 소득의 수입시기를 2012년으로 보아" -/
  f3 : w.year = some 2012
  /-- [s25] 원문: "배당소득세를 원천징수할 것을 고지하고" -/
  f4 : w.disp = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주식의 거래가 주식소각방법에 의한 자본감소절차의 일환으로 이루어진 것이라고" -/
  a1 : w.item = Item.deemedDividend

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Upheld w := by
  exact Or.inl ⟨hf.f4, 20120405, Ref.deemedDividend _ ha.a1 hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.deemedDividend
    resolved := some 20120405
    year := some 2012
    disp := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2016Du49525
