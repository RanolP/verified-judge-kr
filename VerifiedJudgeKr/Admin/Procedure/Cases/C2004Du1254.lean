import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2004-05-28 선고 2004두1254 (건축공사중지명령취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-05-28_2004두1254.md` (sha256 `c8fc922216689908…`).
문장 대장: `docs/admproc21/ledger/2004두1254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2004Du1254

namespace I1

/-!
## 쟁점 2004두1254-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 수긍이 되고"

**미증명** (no_facts): 처분일을 말하는 구절이 없고, 사전통지와 의견제출 기회 부여를 하지 않았다는 사실을 바로 말하는 구절도 없다(위법하다는 결론에서 짐작될 뿐이다). 원심이 급박한 사정이 없다고도 판단했는데 이는 다툰 예외 사유에 대한 결론이라 받지 않았다. 공사 강행의 우려가 예외가 아니라는 것은 이 판결이 출처인 법리다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 공사중지명령" -/
  f1 : w.act = .command
  /-- [s9] 원문: "건축물의 건축에 관한 허가를 받았으나 그 지정·고시 이전에 공사에 착수하지 않아 건축허가의 효력이 상실되었음을 이유로 건축법 제69조 제1항에 의하여 이루어진" -/
  f2 : w.person = .addressee
  /-- [s9] 원문: "건축법 제69조 제1항에 의하여 이루어진" -/
  f3 : w.subject = .general
  /-- [s9] 원문: "많은 액수의 손실보상금을 기대하여 공사를 강행할 우려가 있다는 사정" -/
  f4 : .rushForCompensation ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.rushForCompensation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2004Du1254
