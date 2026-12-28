import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2024-05-09 선고 2023도3914 (폐기물관리법위반)

원문: precedent-kr `형사/대법원/대법원_2024-05-09_2023도3914.md` (sha256 `a5b39eb2d09e1913…`).
문장 대장: `docs/admproc21/ledger/2023도3914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2023Do3914

namespace I1

/-!
## 쟁점 2023도3914-1 — hold-out(사후 검증)

법원의 결론: 문서 방식(제24조) 절차를 어겼다
[s18] 원문: "이 사건 조치명령은 당사자의 동의가 없었음에도 전자문서로 이루어진 처분으로서 구 행정절차법 제24조 제1항을 위반한 하자가 있다"

**미증명** (other): 순환: 신속·경미한 경우에 해당하지 않는다는 것(s22)과 전자우편 송달에 이의하지 않은 것을 동의로 볼 수 없다는 것(s17)이 다툰 결론이다. 처분일(2021. 9. 27.)은 공소사실의 요지(s14)에만 있어 전제로 쓰지 않았고, 전자문서로 신청한 처분이 아니라는 구절도 없다. 문서가 아니어서 남는 길이 동의와 예외뿐이라는 데까지 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 조치명령과 동일한 내용의 폐기물 조치명령" -/
  f1 : w.act = .command
  /-- [s15] 원문: "피고인에게 수차례에 걸쳐 이 사건 조치명령과 동일한 내용의 폐기물 조치명령" -/
  f2 : w.subject = .general
  /-- [s18] 원문: "전자문서로 이루어진 처분" -/
  f3 : w.medium = .electronic
  /-- [s21] 원문: "신속히 처리할 필요가 있다거나 사안이 경미한 경우에 해당하지 않아" -/
  f5 : .swiftForm ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FormOk w → w.eConsent = true ∨ (20220712 ≤ w.dispDate ∧ w.eApplied = true) ∨ w.isSwift ∨ w.isUrgent ∨ w.isMinor ∨ (.specialForm ∈ w.grounds ∧ w.isSpecialForm) := by
  intro h
  rcases h with h | ⟨_, h | h⟩ | ⟨_, h | h | h⟩ | h
  · simp [hf.f3] at h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h.2))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := .electronic
    grounds := [.swiftForm] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2023Do3914
