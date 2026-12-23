import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-06-30 선고 2022다206384 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-06-30_2022다206384.md` (sha256 `4d432367a7d282c0…`).
문장 대장: `docs/tort766/ledger/2022다206384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2022Da206384

namespace I1

/-!
## 쟁점 2022다206384-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s18] 원문: "원심의 판단은 앞서 본 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 소 제기일(권리행사일)을 말하는 문장이 없다. 판결문은 '이 사건 제소 당시'라고만 한다(s9). 안 날이 2018. 9. 20.이라는 판단은 있으나 w.claimDate를 채울 구절이 없어 ¬ ShortLapsed w를 증명할 수 없다. 성년에 도달한 날(2013. 4. 2.)은 피고의 항변을 소개한 구절 안에만 있어 인정사실로 옮기지 않았고, 법원은 민법 제766조 제3항을 적용하지 않았다. 2018. 9. 20.부터 3년이 되는 2021. 9. 20.까지는 단기 시효기간이 지나지 않는다는 점만 부분 증명했다. (검토) '청소년이던 원고'에서 w.minorSexual = true를 옮긴 인정사실은 뺐다. 청소년이 민법상 미성년자라는 것은 구절 밖의 법 지식이고, 성년 도달일은 피고 항변 구절에만 있다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고로서는 피고의 위 성폭력행위에 관한 형사재판에서 유죄판결이 선고된 때 비로소 불법행위의 요건사실을 현실적이고도 구체적으로 인식하게 되었다고 봄이 타당하므로, 피고의 불법행위로 인한 손해배상청구권의 단기소멸시효는 위 형사재판의 제1심판결 선고일인 2018. 9. 20.부터 진행된다고 판단하여" -/
  a1 : ∀ k, w.knewOn k → 20180920 ≤ k
  /-- [s9] 원문: "피고의 불법행위로 인한 손해배상청구권의 단기소멸시효는 위 형사재판의 제1심판결 선고일인 2018. 9. 20.부터 진행된다고 판단하여" -/
  a2 : w.knewOn 20180920

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ∀ c, c ≤ 20210920 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20180920 }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2022Da206384
