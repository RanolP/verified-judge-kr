import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2011-09-21 선고 2011마1258 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2011-09-21_2011마1258.md` (sha256 `a4479acc4fca2407…`).
문장 대장: `docs/prov288/ledger/2011마1258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2011Ma1258

namespace I1

/-!
## 쟁점 2011마1258-1 — 보정용

법원의 결론: 신청할 자격이 없다
[s28] 원문: "재항고인이 독립한 지위에서 사정변경 등을 이유로 직접 피신청인에 대하여 이 사건 가압류의 취소를 구할 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "확정판결에 기한 소유권이전등기청구권을 가지고 있을 뿐 아직 그 등기를 마치는 등으로 소유권을 취득한 것은 아니므로 재항고인이 독립한 지위에서" -/
  f1 : w.applicant = some .outsider
  /-- [s28] 원문: "사정변경 등을 이유로" -/
  f2 : w.ground = some .changed

theorem holding (w : World) (hf : Findings w) : ¬ Standing w := by
  simp [Standing, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .outsider
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011마1258-2 — 보정용

법원의 결론: 신청할 자격이 있다
[s29] 원문: "이 사건 가압류의 취소를 구할 당사자적격은 있다"

**미증명** (vocab_gap): applicant의 subrogee는 채무자나 양수인을 대위한 사람으로 정의되어 있다. 재항고인이 대위한 신청외 1은 가압류 채무자(신청외 2, s25)도 양수인도 아니고, 신청외 2에 대한 이전등기말소 확정판결을 가진 전 소유자다(s19-s24). 그래서 신청인의 지위를 정의대로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "사정변경을 이유로 이 사건 가압류의" -/
  f1 : w.ground = some .changed
  /-- [s29] 원문: "이 사건 가압류의 취소를 구할" -/
  f2 : w.remedy = some .cancel

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.applicant = some .subrogee → Standing w := by
  intro h
  simp [Standing, h, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    remedy := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011마1258-3 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s33] 원문: "이 사건 가압류를 취소할 사정변경이 생긴 경우에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: earlier_judgment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "사정변경을 이유로 이 사건 가압류의" -/
  f1 : w.ground = some .changed
  /-- [s32] 원문: "신청외 2를 상대로 그 이전등기의 말소를 명하는 내용의 승소확정판결을 받았거나" -/
  f2 : w.circumstance = some .earlierJudgment

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  simp [CancelGround, Changed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .earlierJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2011마1258-4 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s33] 원문: "이 사건 가압류를 취소할 사정변경이 생긴 경우에 해당한다고 할 수 없다"

**미증명** (vocab_gap): 재항고인이 신청외 1을 상대로 소유권이전등기 승소확정판결을 받은 사정이다. 가압류등기(2010. 7. 5., s25)보다 뒤인 2011. 3. 18. 판결(s26)이라 보전처분 전의 확정판결을 뜻하는 earlierJudgment에 들어가지 않고, 맞는 circumstance 값이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "사정변경을 이유로 이 사건 가압류의" -/
  f1 : w.ground = some .changed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.ProvisionalCancel.Cases.C2011Ma1258
