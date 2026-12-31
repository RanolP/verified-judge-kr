import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2016-12-15 선고 2014두40531 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2016-12-15_2014두40531.md` (sha256 `baafe6db2c938c1a…`).
문장 대장: `docs/devcharge5/ledger/2014두40531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du40531

namespace I1

/-!
## 쟁점 2014두40531-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 없다(그 분양분을 빼야 하거나 면제해야 한다)
[s15] 원문: "구 보금자리주택건설법에 따른 주택건설사업은 학교용지법 제2조 제2호에 정한 학교용지부담금 부과대상 개발사업에 포함되지 아니한다고 보아야 하고"

이 판결이 스스로 세운 법리로 증명함: no_deeming
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 구 보금자리주택건설법 제35조에 따라 이 사건 주택건설사업에 관한 사업계획변경승인 등을 받은 사실" -/
  f1 : w.schoolAct = some .publicHousing
  /-- [s9] 원문: "피고는 2013. 1. 29. 원고에게 이 사건 주택건설사업에 대하여" -/
  f2 : w.schoolImposed = some 20130129

theorem holding (w : World) (hf : Findings w) : ¬ SchoolLevy w := by
  apply not_school_of_not_listed
  intro h
  simp only [ListedProject, hf.f1] at h
  have := h.2 _ hf.f2
  exact absurd this (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .publicHousing
    schoolImposed := some 20130129 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2014Du40531
