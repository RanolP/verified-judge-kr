import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2008-10-09 선고 2008도5984 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2008-10-09_2008도5984.md` (sha256 `db5f30517908c11d…`).
문장 대장: `docs/wage36/ledger/2008도5984.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2008Do5984

namespace I1

/-!
## 쟁점 2008도5984-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "사용자의 지위에서 위 사업장을 사실상 운영해 온 것이라고 단정짓기는 어렵다 할 것이다"

**미증명** (court_undetermined): 법원은 피고인이 사용자(근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자)에 해당한다고 '단정짓기는 어렵다'고만 하고, 사용자 해당 여부를 더 심리하라며 파기환송했다. 사용자인지 아닌지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전부 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s9] 원문: "2006. 7. 31.경 퇴직한 고소인 공소외 2" -/
  f2 : w.endKind = some .retire

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008도5984-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "더 이상의 적법행위를 기대할 수 없는 경우에 해당한다고 볼 여지도 있음을 배제할 수 없다 할 것이다"

**미증명** (court_undetermined): 법원은 책임조각사유에 해당한다고 '볼 여지도 있음을 배제할 수 없다'고만 하고, 책임조각사유의 존부를 더 심리하라며 파기환송했다. 성의와 노력을 다했는지, 불가피한 사정이 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 4. 11. 법률 제8372호로 전부 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s9] 원문: "2006. 7. 31.경 퇴직한 고소인 공소외 2" -/
  f2 : w.endKind = some .retire

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2008Do5984
