import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2020-07-23 선고 2018다42231 (대여금)

원문: precedent-kr `민사/대법원/대법원_2020-07-23_2018다42231.md` (sha256 `24df36c27486f805…`).
원심: 대구지방법원 2018-08-29 선고 2018나1986, precedent-kr `민사/하급심/대구지방법원_2018-08-29_2018나1986.md` (sha256 `e8205a64bb8f0183…`).
문장 대장: `docs/guar428/ledger/2018다42231.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2018Da42231

namespace I1

/-!
## 쟁점 2018다42231-1 — 보정용

법원의 결론: 보증기간을 이유로 보증책임이 없어지지 않는다
[s15] 원문: "보증인보호법 제7조 제1항에서 정한 3년의 보증기간이 지났다고 해서 보증인의 보증책임이 소멸한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: period_is_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구지방법원 2018-08-29 선고 2018나1986 · a13] 원문: "피고는 2009. 7. 14. 원고에게 변제기 2009. 8. 31., 차용액 합계 120,000,000원, 채무자 소외인으로 된 이행지불각서에 연대보증인으로서 서명무인을 하여 교부한"
  상급심이 수긍함: [s16] "원심판단은 위에서 본 법리에 기초한 것으로 정당하다" -/
  f1 : w.madeOn = 20090714
  /-- [s12] 원문: "소외인은 2009. 7. 14. 원고에게 차용금 합계 120,000,000원, 변제기 2009. 8. 31.로 정한 각서를 작성하여 교부하였고" -/
  f2 : w.debtArose ≤ 20090714

theorem holding (w : World) (hf : Findings w) : PresumedPeriodNoBar w := by
  intro hp hr hs h
  rcases h with ⟨h1, _⟩ | ⟨_, h2⟩ | ⟨_, h4, _⟩ | ⟨_, _, h3, _⟩
  · rw [hp] at h1
    cases h1
  · have hd := hf.f2
    have he : presumedEnd w = 20120714 := by
      simp [presumedEnd, presumedYears, yearsEnd, leap, Date.year, hr, hf.f1]
    rw [he] at h2
    exact absurd (Nat.lt_of_lt_of_le h2 hd) (by decide)
  · exact hs h4
  · rw [hr] at h3
    cases h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20090714
    debtArose := 20090714 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2018Da42231
