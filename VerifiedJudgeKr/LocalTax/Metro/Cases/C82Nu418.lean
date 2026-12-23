import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-11-22 선고 82누418 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-11-22_82누418.md` (sha256 `42621220137b5fa9…`).
문장 대장: `docs/metro13/ledger/82누418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu418

namespace I1

/-!
## 쟁점 82누418-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s9] 원문: "원심판결은 정당하고"

**미증명** (no_facts): 판결문에 법인의 설립·지점 설치·전입이 무엇이고 언제였는지, 부동산 취득일이 언제인지 말하는 구절이 없다. 그래서 설립 등 이전 취득분의 범위(`BeforeScope`) 가운데 설립 등의 날짜로 버전이 정해지는 갈래(`OnB`)를 배제하지 못해 `¬ Scope w`, `¬ Heavy w`를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s8] 원문: "지방세법 제138조 제1항 제3호, 동시행령 제102조 제2항에 의하여 등록세중과세대상이 되는 부동산등기는" -/
  f4 : w.basis = .metroCorp
  /-- [s8] 원문: "피고의 이 사건 등록세 중과세처분은 위법하다" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "1981.1.5. 서울민사지방법원으로 부터 경매개시결정을 얻어 원고가 이를 경락취득하여 같은해 5.22. 그 소유권이전등기를 마친" -/
  f6 : w.regDate = some 19810522

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 업무에 직접 사용하기 위한 부동산취득에 관한 등기로는 볼 수 없고" -/
  a1 : ¬ w.ownUse
  /-- [s8] 원문: "원고의 업무인 여신행위와 관련하여 발생한 불량채권의 회수를 위한 방편으로 일시 행하여 진 것" -/
  a2 : w.creditPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AfterScope w := by
  have hreg : taxDate w = some 19810522 := by simp [taxDate, hf.f5, hf.f6]
  intro h
  rcases h with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, hu⟩ | ⟨_, _, _, hu⟩
  · rw [hf.f5] at ht
    cases ht
  · obtain ⟨_, hd⟩ := hon
    rcases hd with ⟨t, ht, hle⟩ | ⟨a, hq, _⟩
    · rw [hreg] at ht
      cases ht
      exact absurd hle (by decide)
    · rw [hf.f3] at hq
      cases hq
  · exact ha.a1 hu
  · exact ha.a1 hu

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19810522
    creditPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu418
