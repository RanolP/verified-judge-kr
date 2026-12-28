import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2023-12-07 선고 2022두52522 (평가인증등급확인등)

원문: precedent-kr `일반행정/대법원/대법원_2023-12-07_2022두52522.md` (sha256 `d1fd989a9e1c302b…`).
문장 대장: `docs/admproc21/ledger/2022두52522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2022Du52522

namespace I1

/-!
## 쟁점 2022두52522-1 — hold-out(사후 검증)

법원의 결론: 문서 방식(제24조) 절차를 어기지 않았다
[s21] 원문: "구 행정절차법 제24조 제1항에서 정한 처분의 방식을 위반한 절차적 하자가 있다고 보기 어렵다"

**미증명** (other): 순환: 영유아보육법 제30조 제3항과 시행규칙 제32조의3 제2항의 공표 규정이 처분의 방식에 관한 특별한 규정인지(w.isSpecialForm)가 바로 다툰 점이고, 이 판결은 그 점에서 원심을 파기했다. 부분 증명은 문서·전자문서가 아니므로 방식이 맞으려면 신속·경미 또는 특별한 규정의 예외여야 한다는 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "어린이집정보공개포털 홈페이지(http://info.childcare.go.kr)를 통해 위 결정을 공표하였다" -/
  f1 : w.medium = .oral
  /-- [s15] 원문: "2020. 7. 1. 영유아보육법 제30조 제3항, 같은 법 시행규칙 제32조의3 제2항에 근거하여" -/
  f2 : w.dispDate = 20200701
  /-- [s15] 원문: "이 사건 어린이집의 평가등급을 B등급으로 결정한 후" -/
  f3 : w.act = .other
  /-- [s15] 원문: "이 사건 어린이집의 평가등급을 B등급으로 결정한 후" -/
  f4 : w.subject = .general

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FormOk w → (.swiftForm ∈ w.grounds ∧ ((w.dispDate < 20220712 ∧ w.isSwift) ∨ w.isUrgent ∨ w.isMinor)) ∨ (.specialForm ∈ w.grounds ∧ w.isSpecialForm) := by
  intro h
  rcases h with h | h | h | h
  · simp [hf.f1] at h
  · simp [hf.f1] at h
  · exact Or.inl h
  · exact Or.inr h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .other
    dispDate := 20200701
    medium := .oral }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2022Du52522
