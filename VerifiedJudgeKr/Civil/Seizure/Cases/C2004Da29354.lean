import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2004-09-23 선고 2004다29354 (추심금)

원문: precedent-kr `민사/대법원/대법원_2004-09-23_2004다29354.md` (sha256 `f795c740cb5e331d…`).
문장 대장: `docs/seiz246/ledger/2004다29354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2004Da29354

namespace I1

/-!
## 쟁점 2004다29354-1 — 검증용(사후 검증)

법원의 결론: 압류 경합으로 무효가 되지 않는다
[s16] 원문: "나머지 금 6,782,814원 부분에 관하여 소외 3, 소외 4, 원고의 각 압류가 경합되었다고 할 수 없고, 이 부분은 이미 소외 3에게 이전된 것이므로"

**미증명** (rule_gap): 규칙에 이 판결의 중심 법리가 없다: 장래 채권에 관한 앞선 전부명령이 확정되면 그 부분은 이미 앞선 전부채권자에게 이전되어 뒤의 전부명령과 압류 경합이 생기지 않는다(s15). 소외 2의 압류는 소외 3의 전부명령보다 먼저 송달되었고 규칙의 실효 사유(취하·취소 통지)가 없어 규칙에서는 살아 있는 다른 압류로 남는다. 소외 2의 압류를 목록에서 빼면 증명되지만 사실을 규칙에 맞추는 것이 되므로 하지 않았다. 소외 3의 전부명령의 본문 요건과, 뒤에 송달된 소외 4·원고의 압류가 송달 당시 살아 있는 압류가 아니라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 결정정본이 1997. 11. 24. 피고에게 송달되어" -/
  f1 : w.servedOn = some 19971124
  /-- [s9] 원문: "1997. 11. 24. 피고에게 송달되어 그 무렵 확정되었으며" -/
  f2 : w.final = some true
  /-- [s11] 원문: "소외 1은 1982. 4.경 피고 회사에 입사하여 근무하다가 2000. 12. 31. 정년퇴직하였는데" -/
  f3 : w.claim = some .conditional
  /-- [s9] 원문: "청구금액을 금 33,106,480원으로 하여" -/
  f4 : w.seized = some 33106480
  /-- [s9] 원문: "청구금액을 금 28,097,680원으로 하여 소외 1이 피고에 대하여 가지는 1997. 11월분부터의 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대하여 압류 및 전부명령을 받아 그 결정정본이 1997. 10. 28. 피고에게 송달되어" -/
  f5 : ({ kind := .attachment, amount := some 28097680, date := some 19971028 } : Rival) ∈ w.rivals
  /-- [s9] 원문: "청구금액을 금 16,608,900원으로 하여 소외 1이 피고에 대하여 가지는 1999. 4월분부터의 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대한 압류 및 전부명령을 받아 그 결정정본이 1999. 5. 6. 피고에게 송달되어" -/
  f6 : ({ kind := .attachment, amount := some 16608900, date := some 19990506 } : Rival) ∈ w.rivals
  /-- [s8] 원문: "청구금액을 금 24,779,636원으로 하여 소외 1이 피고에 대하여 가지는 임금 및 퇴직금채권의 2분의 1 중 위 가압류된 금 21,879,188원에 대하여는 이를 본압류로 전이하고, 나머지 금 2,900,448원에 달할 때까지의 부분은 이를 압류하는 내용의 가압류를 본압류로 전이하는 채권압류 및 추심명령을 받아 그 결정정본이 2000. 2. 18. 피고에게 송달되었으며" -/
  f7 : ({ kind := .attachment, amount := some 24779636, date := some 20000218 } : Rival) ∈ w.rivals
  /-- [s8] 원문: "청구금액을 금 28,090,444원으로 하여 소외 1이 피고에 대하여 가지는 임금 및 퇴직금 채권의 2분의 1 중 위 가압류된 금 22,000,000원에 대하여는 이를 본압류로 전이하고, 나머지 금 6,090,444원에 달할 때까지의 부분은 이를 압류하는 내용의 가압류를 본압류로 전이하는 채권압류 및 추심명령을 받아 그 결정정본이 2000. 12. 28. 피고에게 송달되었다" -/
  f8 : ({ kind := .attachment, amount := some 28090444, date := some 20001228 } : Rival) ∈ w.rivals
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.rectified = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (ServedThird w ∧ Settled w ∧ ClaimFit w) ∧ ∀ r, r ∈ [({ kind := .attachment, amount := some 16608900, date := some 19990506 } : Rival), { kind := .attachment, amount := some 24779636, date := some 20000218 }, { kind := .attachment, amount := some 28090444, date := some 20001228 }] → r ∈ w.rivals ∧ r.live w = some false := by
  refine ⟨⟨Or.inl ⟨19971124, by simp [serviceDate, hf.f9, hf.f1]⟩, Or.inl hf.f2, Or.inr (Or.inl hf.f3)⟩, ?_⟩
  intro r hr
  simp at hr
  rcases hr with h | h | h <;> subst h
  · exact ⟨hf.f6, by simp [Rival.live, Rival.arrived, serviceDate, hf.f1, hf.f9, precedes]⟩
  · exact ⟨hf.f7, by simp [Rival.live, Rival.arrived, serviceDate, hf.f1, hf.f9, precedes]⟩
  · exact ⟨hf.f8, by simp [Rival.live, Rival.arrived, serviceDate, hf.f1, hf.f9, precedes]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    servedOn := some 19971124
    final := some true
    claim := some .conditional
    seized := some 33106480
    rivals := [{ kind := .attachment, amount := some 28097680, date := some 19971028 }, { kind := .attachment, amount := some 16608900, date := some 19990506 }, { kind := .attachment, amount := some 24779636, date := some 20000218 }, { kind := .attachment, amount := some 28090444, date := some 20001228 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2004Da29354
