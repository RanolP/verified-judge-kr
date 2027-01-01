import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-01-14 선고 2019다282197 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2022-01-14_2019다282197.md` (sha256 `e0bd1d043e24ce90…`).
문장 대장: `docs/tort766/ledger/2019다282197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da282197

namespace I2

/-!
## 쟁점 2019다282197-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s56] 원문: "그로부터 5년 내인 2018. 5. 16. 원고가 이 사건 소를 제기한 이상 장기소멸시효가 완성되었다고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: seized_destroyed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 2018. 5. 16. 이 사건 폐기처분과 공표행위가 불법행위에 해당한다고 주장하면서 이 사건 손해배상청구의 소를 제기하였다" -/
  f1 : w.claimDate = some 20180516
  /-- [s19] 원문: "환송심에서 같은 취지로 무죄판결이 선고되어 2015. 5. 21. 확정되었고, 원고는 2018. 5. 16. 이 사건 폐기처분과 공표행위가 불법행위에 해당한다고 주장하면서" -/
  f2 : w.seizedAcquittalOn = some 20150521

theorem holding (w : World) (hf : Findings w) : LongInTime w := by
  refine ⟨20180516, hf.f1, not_longDone_of_unrealized (n := 20150521) (fun e he => .seizedDestroyed _ hf.f2 he) ?_⟩
  exact Nat.le_trans (by decide) (Nat.add_le_add_left (Nat.mul_le_mul_right 10000 (five_le_longYears w)) 20150521)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20180516
    seizedAcquittalOn := some 20150521 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2019Da282197
