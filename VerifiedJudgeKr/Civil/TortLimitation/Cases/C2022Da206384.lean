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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 창원지방법원 2021-01-12 선고 2019가단110134 · b52] 원문: "원고는 그로부터 3년 내인 2019. 5. 17. 이 사건 소로써 피고를 상대로 손해배상채권을 행사하고 있는바"
  상급심이 수긍함: [s18] "원심의 판단은 앞서 본 법리에 따른 것으로 정당하고" -/
  f1 : w.claimDate = some 20190517

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고로서는 피고의 위 성폭력행위에 관한 형사재판에서 유죄판결이 선고된 때 비로소 불법행위의 요건사실을 현실적이고도 구체적으로 인식하게 되었다고 봄이 타당하므로, 피고의 불법행위로 인한 손해배상청구권의 단기소멸시효는 위 형사재판의 제1심판결 선고일인 2018. 9. 20.부터 진행된다고 판단하여" -/
  a1 : ∀ k, w.knewOn k → 20180920 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 20190517 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20190517
    knewOn := fun d => d = 20180920 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · intro k hk
    exact Nat.le_of_eq hk.symm

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2022Da206384
