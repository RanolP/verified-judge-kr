import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-06-30 선고 2022다206384 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-06-30_2022다206384.md` (sha256 `4d432367a7d282c0…`).
원심: 창원지방법원 2021-12-17 선고 2021나51925, precedent-kr `민사/하급심/창원지방법원_2021-12-17_2021나51925.md` (sha256 `4b3c012720cb83e9…`).
제1심: 창원지방법원 2021-01-12 선고 2019가단110134, precedent-kr `민사/하급심/창원지방법원_2021-01-12_2019가단110134.md` (sha256 `77da3b6cdd08acf4…`).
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

**미증명** (other): 순환: 안 날이 성년이 된 2013. 4. 2.인가 형사 제1심 유죄판결 선고일인 2018. 9. 20.인가가 상고심까지 다툰 핵심이다(s8, s9, s18). 2018. 9. 20.에 비로소 알았다는 평가를 knewOn의 전제로 받으면 ¬ ShortLapsed w는 날짜 계산만 남는다. 여러 사정을 종합해 안 날을 정하는 판단이라 사실에서 끌어내는 규칙이 없다. 소 제기일(2019. 5. 17.)은 원심이 인용한 제1심 b52에서 옮겼다. 2021. 9. 20.까지는 단기 시효기간이 지나지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 창원지방법원 2021-01-12 선고 2019가단110134 · b52] 원문: "원고는 그로부터 3년 내인 2019. 5. 17. 이 사건 소로써 피고를 상대로 손해배상채권을 행사하고 있는바"
  상급심이 수긍함: [s18] "원심의 판단은 앞서 본 법리에 따른 것으로 정당하고" -/
  f1 : w.claimDate = some 20190517

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고로서는 피고의 위 성폭력행위에 관한 형사재판에서 유죄판결이 선고된 때 비로소 불법행위의 요건사실을 현실적이고도 구체적으로 인식하게 되었다고 봄이 타당하므로, 피고의 불법행위로 인한 손해배상청구권의 단기소멸시효는 위 형사재판의 제1심판결 선고일인 2018. 9. 20.부터 진행된다고 판단하여" -/
  a1 : ∀ k, w.knewOn k → 20180920 ≤ k
  /-- [s9] 원문: "피고의 불법행위로 인한 손해배상청구권의 단기소멸시효는 위 형사재판의 제1심판결 선고일인 2018. 9. 20.부터 진행된다고 판단하여" -/
  a2 : w.knewOn 20180920

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, c ≤ 20210920 → ¬ ShortRunOut w c := by
  intro c hc ⟨_, k, hk, hlt⟩
  have h : c ≤ addYears k 3 := Nat.le_trans hc (Nat.add_le_add_right (ha.a1 k hk) 30000)
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20180920
    claimDate := some 20190517 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2022Da206384
