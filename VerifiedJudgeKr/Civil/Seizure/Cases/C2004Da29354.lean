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

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s16] 원문: "소외 3, 소외 4, 원고의 각 압류가 경합되었다고 할 수 없고, 이 부분은 이미 소외 3에게 이전된 것이므로"

이 판결이 스스로 세운 법리로 증명함: prior_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "압류 및 전부명령을 받아 그 결정정본이 1997. 11. 24. 피고에게 송달되어" -/
  f1 : w.order = some .transfer
  /-- [s9] 원문: "그 결정정본이 1997. 11. 24. 피고에게 송달되어" -/
  f2 : w.servedOn = some 19971124
  /-- [s9] 원문: "1997. 11. 24. 피고에게 송달되어 그 무렵 확정되었으며" -/
  f3 : w.final = some true
  /-- [s11] 원문: "소외 1은 1982. 4.경 피고 회사에 입사하여 근무하다가 2000. 12. 31. 정년퇴직하였는데" -/
  f4 : w.claim = some .conditional
  /-- [s9] 원문: "① 소외 2는 1997. 10. 24. 창원지방법원 97타기5463, 5464호로 소외 1에 대한 □□공증인합동사무소 작성 97년증서제5505호 집행력 있는 공정증서정본에 기하여 청구금액을 금 28,097,680원으로 하여 소외 1이 피고에 대하여 가지는 1997. 11월분부터의 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대하여 압류 및 전부명령을 받아 그 결정정본이 1997. 10. 28. 피고에게 송달되어 그 무렵 확정되었고, ② 소외 3은 1997. 11. 21. 창원지방법원 97타기6080, 6081호로 소외 1에 대한 □□공증인합동사무소 작성 97년증서제5937호 집행력 있는 공정증서정본에 기하여 청구금액을 금 33,106,480원으로 하여 소외 1이 피고에 대하여 가지는 1997. 11월분부터의 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대하여 압류 및 전부명령을 받아 그 결정정본이 1997. 11. 24. 피고에게 송달되어 그 무렵 확정되었으며, ③ 소외 4는 1999. 5. 1. 창원지방법원 99타기25375호로 소외 1에 대한 □□법무법인 작성 99년증서제1588호 집행력 있는 공정증서정본에 기하여 청구금액을 금 16,608,900원으로 하여 소외 1이 피고에 대하여 가지는 1999. 4월분부터의 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대한 압류 및 전부명령을 받아 그 결정정본이 1999. 5. 6. 피고에게 송달되어 그 무렵 확정되었다" -/
  f5 : w.rivals.take 2 = [{ kind := .attachment, whole := some false, amount := some 28097680, date := some 19971028, lapse := some .transferred }, { kind := .attachment, whole := some false, amount := some 16608900, date := some 19990506 }]
  /-- [s8] 원문: "① 1999. 12. 3. 창원지방법원 99카단20582호로 청구금액을 금 21,879,188원으로 하여 채무자 소외 1이 제3채무자인 피고에 대하여 가지는 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대한 가압류결정을 받아 그 결정정본이 그 무렵 피고에게 송달되었고, 2000. 2. 16. 창원지방법원 2000타기637호로 소외 1에 대한 창원지방법원 마산시법원 99차7981호 집행력 있는 지급명령정본에 기하여 청구금액을 금 24,779,636원으로 하여 소외 1이 피고에 대하여 가지는 임금 및 퇴직금채권의 2분의 1 중 위 가압류된 금 21,879,188원에 대하여는 이를 본압류로 전이하고, 나머지 금 2,900,448원에 달할 때까지의 부분은 이를 압류하는 내용의 가압류를 본압류로 전이하는 채권압류 및 추심명령을 받아 그 결정정본이 2000. 2. 18. 피고에게 송달되었으며, ② 1999. 5. 21. 창원지방법원 99카단8491호로 청구금액을 금 22,000,000원으로 하여 소외 1이 피고에 대하여 가지는 임금 및 퇴직금채권의 2분의 1 중 위 청구금액에 달할 때까지의 부분에 대한 가압류결정을 받아 그 결정정본이 그 무렵 피고에게 송달되었고, 2000. 12. 26. 창원지방법원 2000타기6036호로 소외 1에 대한 창원지방법원 2000가단10133호 집행력 있는 판결정본에 기하여 청구금액을 금 28,090,444원으로 하여 소외 1이 피고에 대하여 가지는 임금 및 퇴직금 채권의 2분의 1 중 위 가압류된 금 22,000,000원에 대하여는 이를 본압류로 전이하고, 나머지 금 6,090,444원에 달할 때까지의 부분은 이를 압류하는 내용의 가압류를 본압류로 전이하는 채권압류 및 추심명령을 받아 그 결정정본이 2000. 12. 28. 피고에게 송달되었다" -/
  f6 : w.rivals.drop 2 = [{ kind := .provisional, whole := some false, amount := some 21879188, timing := some .after }, { kind := .attachment, whole := some false, amount := some 24779636, timing := some .after, date := some 20000218 }, { kind := .provisional, whole := some false, amount := some 22000000, timing := some .after }, { kind := .attachment, whole := some false, amount := some 28090444, timing := some .after, date := some 20001228 }]
  /-- [s16] 원문: "소외 3, 소외 4, 원고의 각 압류가 경합되었다고 할 수 없고" -/
  f7 : w.objections = [.overlap]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.rectified = none

theorem holding (w : World) (hf : Findings w) : Stands w := by
  refine ⟨⟨hf.f1, Or.inl ⟨19971124, by simp [serviceDate, hf.f8, hf.f2]⟩, Or.inl hf.f3, Or.inr (Or.inl hf.f4)⟩, by simp [hf.f7], ?_⟩
  intro o ho
  simp [hf.f7] at ho
  subst ho
  have hl := (List.take_append_drop 2 w.rivals).symm
  rw [hf.f5, hf.f6] at hl
  refine ⟨by simp [hl], Or.inr (Or.inl ?_)⟩
  intro r hr
  rw [hl] at hr
  simp at hr
  rcases hr with h | h | h | h | h | h <;> subst h <;>
    simp [Rival.live, Rival.arrived, Rival.lapsed, serviceDate, hf.f2, hf.f8, precedes]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19971124
    final := some true
    claim := some .conditional
    rivals := [{ kind := .attachment, whole := some false, amount := some 28097680, date := some 19971028, lapse := some .transferred }, { kind := .attachment, whole := some false, amount := some 16608900, date := some 19990506 }, { kind := .provisional, whole := some false, amount := some 21879188, timing := some .after }, { kind := .attachment, whole := some false, amount := some 24779636, timing := some .after, date := some 20000218 }, { kind := .provisional, whole := some false, amount := some 22000000, timing := some .after }, { kind := .attachment, whole := some false, amount := some 28090444, timing := some .after, date := some 20001228 }]
    objections := [.overlap] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2004Da29354
