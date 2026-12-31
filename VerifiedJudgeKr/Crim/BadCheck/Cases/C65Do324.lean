import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1966-09-27 선고 65도324 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1966-09-27_65도324.md` (sha256 `a977aed56bbfd7fc…`).
문장 대장: `docs/badcheck2/ledger/65도324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C65Do324

namespace I1

/-!
## 쟁점 65도324-1 — hold-out(사후 검증)

법원의 결론: 면소 사유(일반사면, 공소시효 완성)가 있다
[s5] 원문: "위 범죄는 1963.12.14. 공포시행된 일반사면령에 의하여 사면되었다할 것임에도"

이 판결이 스스로 세운 법리로 증명함: amnesty_by_issue_date, complete_at_issue
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s5] 원문: "그 정시일에 예금부족으로 지급되지 않게 하여서 부정 수표를 발행한 것이라 함에" -/
  f1 : w.charge = .oldShort
  /-- [s5] 원문: "1963.3.10경 피고인가에서 전주시 B 거주 C에게 지급기일 동년 12.20 수표번호 D 액면금 500,000원의 수표 1매를 발행하여" -/
  f2 : ∃ a : Nat, w.actDate = some a ∧ a < 19631214
  /-- [s5] 원문: "위 범죄는 1963.12.14. 공포시행된 일반사면령에 의하여" -/
  f3 : w.amnestyOn = some 19631214

theorem holding (w : World) (hf : Findings w) : Amnestied w := by
  obtain ⟨a, ha', hlt⟩ := hf.f2
  exact ⟨by simp [hf.f1], by simp [hf.f1], a, 19631214, ha', hf.f3, hlt⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .oldShort
    actDate := some 19630310
    amnestyOn := some 19631214 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C65Do324
