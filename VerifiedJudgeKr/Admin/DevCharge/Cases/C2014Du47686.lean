import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2016-11-24 선고 2014두47686 (학교용지부담금부과처분취소등청구의소)

원문: precedent-kr `일반행정/대법원/대법원_2016-11-24_2014두47686.md` (sha256 `ec908876a4e4cc4e…`).
문장 대장: `docs/devcharge5/ledger/2014두47686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2014Du47686

namespace I1

/-!
## 쟁점 2014두47686-1 — 보정용

법원의 결론: 학교용지부담금을 부과할 수 없다(그 분양분을 빼야 하거나 면제해야 한다)
[s15] 원문: "공공주택건설법에 따른 단지조성사업은 학교용지법 제2조 제2호에 정한 학교용지부담금 부과대상 개발사업에 포함되지 아니한다고 보아야 하고"

이 판결이 스스로 세운 법리로 증명함: no_deeming
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 공공주택건설법 제4조에 따라 이 사건 국민임대주택단지조성사업" -/
  f1 : w.schoolAct = some .publicHousing
  /-- [s9] 원문: "피고 부천시장은 2013. 1. 10. 원고에게" -/
  f2 : w.schoolImposed = some 20130110

theorem holding (w : World) (hf : Findings w) : ¬ SchoolLevy w := by
  apply not_school_of_not_listed
  intro h
  simp only [ListedProject, hf.f1] at h
  exact absurd (h.2 _ hf.f2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .publicHousing
    schoolImposed := some 20130110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2014Du47686
