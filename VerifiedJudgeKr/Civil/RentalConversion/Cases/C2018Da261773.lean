import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-02 선고 2018다261773 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2023-02-02_2018다261773.md` (sha256 `e484a03bbd70f365…`).
문장 대장: `docs/rent21/ledger/2018다261773.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2018Da261773

namespace I1

/-!
## 쟁점 2018다261773-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s23] 원문: "이 사건 분양전환가격이 구 임대주택법 등 관련 법령에서 정한 분양전환가격 산정기준에 따른 금액을 초과하는지 여부와 이에 따라 이 사건 부제소합의가 무효인지 여부를 심리·판단하였어야 한다"

**미증명** (court_undetermined): 초과 여부를 원심이 심리하지 않았다는 이유로 파기환송했다. 금액도 "원심 판시 금액"이라고만 하고, 분양전환 합의일은 "2013. 11.경"이라 날이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설 임대주택인 이 사건 아파트를 건축하여" -/
  f1 : w.publicBuilt = some true
  /-- [s14] 원문: "피고는 2013. 10. 14. 완주군으로부터 이 사건 아파트에 관하여 임대주택 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20131014

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    approvalDate := some 20131014 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다261773-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s22] 원문: "위 강행법규의 입법 취지가 몰각될 여지가 있다"

**미증명** (court_undetermined): 부제소합의가 무효인지는 초과 여부에 달렸다고 하고 파기환송했다. 부제소합의의 효력은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "공공건설 임대주택인 이 사건 아파트를 건축하여" -/
  f1 : w.publicBuilt = some true
  /-- [s14] 원문: "피고는 2013. 10. 14. 완주군으로부터 이 사건 아파트에 관하여 임대주택 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20131014

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    approvalDate := some 20131014 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2018Da261773
