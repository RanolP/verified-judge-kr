import VerifiedJudgeKr.Design.Rules

/-!
# 특허법원 2006-11-02 선고 2006허6365 (권리범위확인(디))

원문: precedent-kr `특허/하급심/특허법원_2006-11-02_2006허6365.md` (sha256 `04de078917fefcdd…`).
문장 대장: `docs/design33/ledger/2006허6365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2006Heo6365

namespace I1

/-!
## 쟁점 2006허6365-1 — hold-out(사후 검증)

법원의 결론: 권리범위확인심판의 확인의 이익이 있다
[s34] 원문: "이 사건 권리범위확인 심판청구가 확인의 이익이 없어 부적법하다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "소극적 권리범위확인심판을 청구하였는데" -/
  f1 : w.scopeKind = some .negative
  /-- [s34] 원문: "확인대상디자인의 실시가능성이 전혀 없지 않은 이상" -/
  f2 : w.plansToPractise ≠ some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.aliveAtDecision = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.baseEnded = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.targetUndisputed = none

theorem holding (w : World) (hf : Findings w) : ¬ NoScopeInterest w := by
  simp [NoScopeInterest, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .negative
    plansToPractise := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006허6365-2 — hold-out(사후 검증)

법원의 결론: 확인대상디자인이 등록디자인의 권리범위에 속하지 않는다
[s38] 원문: "확인대상디자인은 이 사건 등록디자인의 권리범위에 속하지 아니한다고 할 것이다"

**미증명** (vocab_gap): 순환: 원고가 다툰 유사 여부에 대한 법원의 결론(¬ w.targetSimilar, s38)을 그대로 받아야만 선다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "소극적 권리범위확인심판을 청구하였는데" -/
  f1 : w.scopeKind = some .negative
  /-- [s11] 원문: "2003. 3. 27./2003. 11. 8." -/
  f2 : w.filed = some 20030327

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .negative
    filed := some 20030327 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2006Heo6365
