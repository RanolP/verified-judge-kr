import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1997-04-11 선고 97도249 (특정경제범죄가중처벌등에관한법률위반(사기)·부정수표단속법위반·강제집행면탈)

원문: precedent-kr `형사/대법원/대법원_1997-04-11_97도249.md` (sha256 `bfee395555937f2c…`).
문장 대장: `docs/badcheck2/ledger/97도249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C97Do249

namespace I1

/-!
## 쟁점 97도249-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s28] 원문: "필요한 심리를 다 하지 않았거나 채증법칙에 위배하여 판결에 영향을 미친 위법을 범한 것이라 할 것이다."

**미증명** (court_undetermined): 발행 당시 예견했다고 인정하기에 부족하다고 하면서 수표마다 자금사정을 더 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s19] 원문: "피고인이 1991. 9. 12. 광주은행 충장로지점과 수표계약을 체결하고 수표거래를 하여 오던 중" -/
  f2 : w.role = some .issuer
  /-- [s19] 원문: "위 은행의 당좌수표 1장을 발행한 것을 비롯하여" -/
  f3 : w.act = some .delivered
  /-- [s19] 원문: "발행일 "1996. 5. 26."로 된" -/
  f4 : w.faceDate = some (.on 19960526)
  /-- [s19] 원문: "각 그 소지인이 지급제시기일 내에 위 은행에 지급제시하였으나" -/
  f5 : w.withinPeriod = some true
  /-- [s19] 원문: "예금부족으로 각 지급되지 않은 사실을 인정하고" -/
  f6 : w.refusal = some .shortFunds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ PresentedInTime w ∧ RefusedForListedCause w := by
  refine ⟨Or.inl ⟨.issuer, hf.f2, by simp⟩, hf.f3, ?_, Or.inl hf.f6⟩
  simp only [PresentedInTime, hf.f4, hf.f5]
  split <;> simp

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    role := some .issuer
    act := some .delivered
    faceDate := some (.on 19960526)
    withinPeriod := some true
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C97Do249
