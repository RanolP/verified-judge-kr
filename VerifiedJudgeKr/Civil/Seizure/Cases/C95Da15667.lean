import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-02-13 선고 95다15667 (전부금)

원문: precedent-kr `민사/대법원/대법원_1998-02-13_95다15667.md` (sha256 `a41f0f21dfddb5d3…`).
문장 대장: `docs/seiz246/ledger/95다15667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C95Da15667

namespace I1

/-!
## 쟁점 95다15667-1 — 보정용

법원의 결론: 전부명령은 효력이 있다
[s16] 원문: "같은 날 이 사건 매매대금 반환청구채권은 원고에게 적법하게 이전되었다고 할 것이다"

**미증명** (rule_conflict): 규칙 serviceDate는 사망자인 제3채무자를 상속인으로 고친 경정(deadToHeir)도 경정결정이 송달된 때(1993. 5. 12.) 효력이 생긴다고 하고 이 판결을 출처로 든다. 그러나 이 판결은 반대로, 경정결정이 확정되면 당초 명령이 송달된 때(1993. 4. 1.)로 소급한다고 했다(s10, s13, s16). 경정결정 송달 때라는 것은 이 판결이 파기한 원심의 판단이다(s8, s17). 규칙대로면 1993. 4. 26. 송달된 가압류가 앞서게 되어 OverlapVoid가 서고 법원과 반대 결론이 난다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1993. 3. 30. 제3채무자가 위 망인으로 표시된 이 사건 압류 및 전부명령을 받고" -/
  f1 : w.ordered = some 19930330
  /-- [s15] 원문: "그 상속인인 피고가 1993. 4. 1.과 같은 해 5. 12.경 위 각 결정정본을 현실적으로 수령하고도" -/
  f2 : w.servedOn = some 19930401
  /-- [s15] 원문: "제3채무자의 표시를 위 망인에서 그 상속인인 피고로 경정하는 이 사건 경정결정을 받았으며" -/
  f3 : w.rectified = some .deadToHeir
  /-- [s15] 원문: "그 상속인인 피고가 1993. 4. 1.과 같은 해 5. 12.경 위 각 결정정본을 현실적으로 수령하고도" -/
  f4 : w.rectServedOn = some 19930512
  /-- [s15] 원문: "이들은 각 그 시경 확정되었음을 알 수 있다" -/
  f5 : w.final = some true
  /-- [s8] 원문: "금 150,000,000원의 반환청구채권(이하 이 사건 매매대금 반환청구채권이라 한다)을 가지게 된 사실" -/
  f6 : w.claim = some .present
  /-- [s8] 원문: "이 사건 매매대금 반환청구채권 금 150,000,000원에 관하여 압류 및 전부명령(이하 이 사건 압류 및 전부명령이라 한다)을 받고" -/
  f7 : w.seizedWhole = some true
  /-- [s8] 원문: "1993. 4. 9. 서울민사지방법원 93카합2906호로 위 소외 1의 피고에 대한 이 사건 매매대금 반환청구채권에 관하여 가압류결정을 받아 같은 달 26. 위 가압류결정 정본이 피고에게 송달된 사실" -/
  f8 : w.rivals = [{ kind := .provisional, date := some 19930426 }]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Settled w ∧ ClaimFit w := by
  exact ⟨Or.inl hf.f5, Or.inl hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 19930330
    servedOn := some 19930401
    rectified := some .deadToHeir
    rectServedOn := some 19930512
    final := some true
    claim := some .present
    seizedWhole := some true
    rivals := [{ kind := .provisional, date := some 19930426 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C95Da15667
