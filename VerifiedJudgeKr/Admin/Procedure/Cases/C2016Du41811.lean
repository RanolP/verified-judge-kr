import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2016-10-27 선고 2016두41811 (시정명령처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2016-10-27_2016두41811.md` (sha256 `1d325d9c29d310d9…`).
문장 대장: `docs/admproc21/ledger/2016두41811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2016Du41811

namespace I1

/-!
## 쟁점 2016두41811-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s34] 원문: "원고에게 행정절차법에 따른 적법한 사전통지를 하거나 의견제출의 기회를 부여하였다고 볼 수 없다"

**미증명** (other): 순환: 전화 통지와 현장조사의 문답이 사전통지·의견제출의 기회였는지가 원심과 갈린 다툼이다(s31, s32, s35). s28은 "별도의" 절차를 거치지 않았다고만 하므로 noticed = false, opinionChance = false로 받으면 그 결론을 받는 것이다. 시인·진술 사정이 전부라는 구절도 없다. 권익을 제한하는 처분이고 시인은 예외 사유가 아니라는 데까지 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 건축법 위반행위에 대한 시정명령" -/
  f1 : w.act = .command
  /-- [s27] 원문: "건축법 제14조 또는 제19조를 위반한 것이어서 시정명령이 나갈 것" -/
  f3 : w.subject = .general
  /-- [s28] 원문: "2014. 5. 15. 이 사건 처분을 하였다" -/
  f4 : w.dispDate = 20140515
  /-- [s33] 원문: "현장조사에서 원고가 위반사실을 시인하였다거나 위반경위를 진술하였다는 사정만으로는" -/
  f8 : .admitted ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ ¬ NoticeGround w .admitted := by
  exact ⟨by simp [Adverse, hf.f1], fun h => h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20140515
    grounds := [.admitted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2016Du41811
