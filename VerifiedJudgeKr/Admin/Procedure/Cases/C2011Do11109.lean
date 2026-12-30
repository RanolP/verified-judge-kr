import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2011-11-10 선고 2011도11109 (소방시설설치유지및안전관리에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2011-11-10_2011도11109.md` (sha256 `b6d89573f2dda93a…`).
문장 대장: `docs/admproc21/ledger/2011도11109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Do11109

namespace I1

/-!
## 쟁점 2011도11109-1 — 보정용

법원의 결론: 문서 방식(제24조) 절차를 어겼다
[s10] 원문: "행정처분인 위 시정보완명령을 구두로 고지한 것은 행정절차법 제24조에 위반한 것"

**미증명** (no_facts): 신속을 요하거나 사안이 경미한 경우, 다른 법령의 특별한 규정에 해당하지 않는다거나 그런 주장이 없다는 구절이 없어 w.grounds를 알 수 없다. 문서도 전자문서도 아니어서 그 예외가 아니면 방식에 맞지 않는다는 데까지만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 각 구분건물의 자동화재탐지설비 미설치에 대한 정비를 해야 한다는 내용" -/
  f1 : w.act = .command
  /-- [s9] 원문: "피고인에 대하여 조치를 명한 사항" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "소방시설 설치유지 및 안전관리에 관한 법률 제9조에 의거하여" -/
  f3 : w.subject = .general
  /-- [s9] 원문: "2010. 4. 1." -/
  f4 : 20100401 ≤ w.dispDate
  /-- [s9] 원문: "피고인을 방문하여 구두로 위 시정보완명령의 내용을 고지한 사실" -/
  f5 : w.medium = .oral

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FormOk w → (.swiftForm ∈ w.grounds ∧ ((w.dispDate < 20220712 ∧ w.isSwift) ∨ w.isUrgent ∨ w.isMinor)) ∨ (.specialForm ∈ w.grounds ∧ w.isSpecialForm) := by
  intro h
  simpa [FormOk, hf.f5] using h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := .oral
    dispDate := 20100410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Do11109
