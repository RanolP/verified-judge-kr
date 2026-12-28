import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2024-01-25 선고 2023도12793 (폐기물관리법위반)

원문: precedent-kr `형사/대법원/대법원_2024-01-25_2023도12793.md` (sha256 `fe3e70282ccdd6bf…`).
문장 대장: `docs/admproc21/ledger/2023도12793.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2023Do12793

namespace I1

/-!
## 쟁점 2023도12793-1 — hold-out(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다(심리 미진 파기환송, 판단하지 않음)
[s33] 원문: "2차 조치명령 전에 사전통지 또는 의견청취 절차를 거쳤는지, 2차 조치명령의 성질에 비추어 행정절차법 제21조 제4항에 따라 그러한 절차를 거치지 아니할 수 있는 예외적인 경우에 해당하는지 등에 관하여 심리하지 아니한 채"

**미증명** (court_undetermined): 2차 조치명령 전에 사전통지·의견청취를 했는지, 예외에 해당하는지를 심리하라며 파기환송했다(s33-s34). 했는지 확인할 증거가 보이지 않는다(s29)는 말은 하지 않았다는 인정이 아니어서 w.noticed = false로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "‘2021. 8. 31.까지 이 사건 토지에 불법 적치한 이 사건 폐기물을 적법하게 처리하라.’는 내용의 2차 조치명령" -/
  f1 : w.act = .command
  /-- [s27] 원문: "피고인은 2021. 5. 3.경 광주시장으로부터" -/
  f2 : w.person = .addressee
  /-- [s27] 원문: "불법 적치한 이 사건 폐기물을 적법하게 처리하라" -/
  f3 : w.subject = .general
  /-- [s27] 원문: "2021. 5. 3.경" -/
  f4 : 20210401 ≤ w.dispDate ∧ w.dispDate ≤ 20210630

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20210503 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2023Do12793
