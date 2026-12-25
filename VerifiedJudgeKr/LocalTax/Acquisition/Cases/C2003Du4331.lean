import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2003-08-19 선고 2003두4331 (지방세환급)

원문: precedent-kr `세무/대법원/대법원_2003-08-19_2003두4331.md` (sha256 `e50c2d2f228fd173…`).
문장 대장: `docs/acq7/ledger/2003두4331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2003Du4331

namespace I1

/-!
## 쟁점 2003두4331-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s8] 원문: "판단한 것은 옳고"

**미증명** (no_facts): 원고 명의 소유권이전등기를 마쳤다는 사실을 인정사실 문장이 직접 말하지 않는다("소유권을 취득한 것"은 판단이다). 비과세(공유권 분할) 비해당은 cause로 닫히지만 취득 경로가 열리지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산의 소유권을 취득한 것" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "이혼에 따른 재산분할로서" -/
  f2 : w.cause = .propertyDivision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .propertyDivision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2003Du4331
