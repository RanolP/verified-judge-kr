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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주식을 소각하기로 결의" -/
  f1 : w.item = Item.deemedDividend
  /-- [s12] 원문: "2012. 4. 5. 임시주주총회를 개최" -/
  f2 : w.resolved = some 20120405
  /-- [s25] 원문: "2012년으로 보아" -/
  f3 : w.year = some 2012
  /-- [s25] 원문: "과세한 이 사건 처분" -/
  f4 : w.disp = true

theorem holding (w : World) (hf : Findings w) : Upheld w := by
  exact Or.inl ⟨hf.f4, 20120405, Ref.deemedDividend _ hf.f1 hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.deemedDividend
    resolved := some 20120405
    year := some 2012
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2016Du49525
