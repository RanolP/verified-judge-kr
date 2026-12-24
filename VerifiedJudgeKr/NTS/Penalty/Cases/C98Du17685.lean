import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2000-08-22 선고 98두17685 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-08-22_98두17685.md` (sha256 `76f44c1517c79e34…`).
문장 대장: `docs/nts48/ledger/98두17685.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C98Du17685

namespace I2

/-!
## 쟁점 98두17685-2 — 보정용

법원의 결론: 가산세를 부과할 수 없다
[s11] 원문: "이 사건 가산세의 납세고지처분 부분이 위법하다는 원심의 결론 자체는 정당"

**미증명** (rule_gap): 다툼: 전산장애와 담당공무원의 세액 오기로 기한 내 납부를 못 한 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "사실상 불가능"(s10)에서 정당한 사유를 끌어내는 법리는 "기대하는 것이 무리인 사정"이라는 평가 요건뿐이며, 그 평가가 곧 결론이다. 위반 사실만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "접수일자를 1995. 6. 13.로 하여 이 사건 토지의 소유권이전등기에 관한 사항을 등기부에 기입한 사실" -/
  f1 : w.registeredOn = some 19950613
  /-- [s10] 원문: "위 등록세납부서에 의한 등록세 등 120,457,750원을 그 다음날 오전에 납부하게 되었다" -/
  f2 : w.paidOn = some 19950614

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Breach w := by
  exact Or.inr (Or.inr ⟨19950613, 19950614, hf.f1, hf.f2, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registeredOn := some 19950613
    paidOn := some 19950614 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C98Du17685
