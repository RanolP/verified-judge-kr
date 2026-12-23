import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-09-04 선고 2013다215843 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2013다215843.md` (sha256 `b3948d1c1ab3b22d…`).
문장 대장: `docs/tort766/ledger/2013다215843.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da215843

namespace I2

/-!
## 쟁점 2013다215843-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "원고의 피고들에 대한 손해배상청구권은 소멸시효의 완성으로 소멸되었다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2011. 9. 9. 제기되었음이 기록상 명백하므로" -/
  f1 : w.claimDate = some 20110909

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "피고 신용카드사들에 대한 손해배상청구권은 피고 롯데카드 주식회사의 행정소송 판결이 상고기각으로 확정된 2009. 3. 26.부터, 피고 VAN사들에 대한 손해배상청구권은 피고 주식회사 코밴의 행정소송 판결이 상고기각으로 확정된 2009. 8. 27.부터 민법 제766조 제1항에 정한 3년의 단기소멸시효가 진행된다" -/
  a1 : ∀ k, w.knewOn k → 20090326 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 20110909 hf.f1 (fun k hk => le_addYears_of_le (x := 20090326) (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20110909 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da215843
