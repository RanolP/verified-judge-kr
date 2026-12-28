import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-23 선고 2020다239823 (수분양권자지위확인등)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2020다239823.md` (sha256 `eafe718169533a90…`).
문장 대장: `docs/rent21/ledger/2020다239823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da239823

namespace I1

/-!
## 쟁점 2020다239823-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s29] 원문: "원고 3 등이 앞서 본 구 주택공급규칙 제10조 제6항이 정한 절차와 요건에 따라 입주자로 선정되었는지 여부를 가렸어야 했다"

**미증명** (court_undetermined): 대법원은 원고 3 등이 구 주택공급규칙 제10조 제6항에 따라 선정됐는지를 심리하지 않았다고 파기환송했을 뿐 자격이 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "피고는 2018. 3. 26. 광양시장으로부터 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20180326
  /-- [s31] 원문: "구 임대주택법 제21조 제1항 제4호가 정한" -/
  f3 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    approvalDate := some 20180326,
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다239823-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s35] 원문: "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 원고 1, 2 등이 계속 거주했고 입주부터 분양전환까지 무주택이었다는 말은 "거주한 무주택자인 임차인에 해당한다"는 원심의 결론으로만 적혀 있다. 그 해당 여부가 다툰 점이므로 이를 거주·무주택 사실로 받으면 순환이다. 따로 적은 거주·주택 소유 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "피고는 2018. 3. 26. 광양시장으로부터 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20180326
  /-- [s34] 원문: "구 임대주택법 제21조 제1항 제1호에서 정한" -/
  f3 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    approvalDate := some 20180326,
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020다239823-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s27] 원문: "공개모집절차 등을 거치지 않아도 된다는 예외를 인정할 수는 없다"

**미증명** (rule_gap): 대법원은 청약할 선순위자가 없을 것이 분명해도 공개모집절차를 생략한 선착순 선정은 인정되지 않는다고 결론을 냈다. 규칙은 선착순 경로인지를 사실(route)로만 받고 구 주택공급규칙이 정한 선정 절차와 그 예외를 담고 있지 않으며 이에 맞는 목표도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.RentalConversion.Cases.C2020Da239823
