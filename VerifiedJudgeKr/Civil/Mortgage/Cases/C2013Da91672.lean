import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2014-10-27 선고 2013다91672 (양수금)

원문: precedent-kr `민사/대법원/대법원_2014-10-27_2013다91672.md` (sha256 `7e85f39466b663a0…`).
문장 대장: `docs/mort360/ledger/2013다91672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2013Da91672

namespace I1

/-!
## 쟁점 2013다91672-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "대여금채권의 존재 여부 및 그 대여금채권과 전세금반환채권의 변제기의 선후관계 등에 관하여 심리하여 상계의 허용 여부를 판단하였어야 함에도"

**미증명** (court_undetermined): 대여금채권이 있는지, 그 변제기가 전세금반환채권의 변제기보다 먼저 또는 동시에 오는지를 심리하지 않았다며 파기환송했다(s14). 전세권설정자의 상계로 대항할 수 있는지를 정하는 법리(s9)도 규칙에 없다. 대여 사실은 피고 주장이라 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2010. 9. 20. 위 전세권에 관하여 채권최고액 1억 원의 전세권근저당권설정등기를 마친 사실" -/
  f1 : w.kind = some .keun ∧ w.maxAmount = some 100000000
  /-- [s10] 원문: "물상대위에 의한 채권압류 및 추심명령을 받았고" -/
  f2 : w.exercise = some .attachment
  /-- [s10] 원문: "위 결정이 2012. 7. 9. 피고에게 송달된 사실" -/
  f3 : w.exercisedOn = some 20120709

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    maxAmount := some 100000000
    exercise := some .attachment
    exercisedOn := some 20120709 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2013Da91672
