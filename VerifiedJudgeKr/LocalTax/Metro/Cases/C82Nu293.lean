import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-07-26 선고 82누293 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-26_82누293.md` (sha256 `c3a8b69cc9ec6d98…`).
문장 대장: `docs/metro13/ledger/82누293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu293

namespace I1

/-!
## 쟁점 82누293-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s14] 원문: "위와 같은 원심조치에 수긍이 가고 아무런 위법이 없으니 이 점을 다투는 논지는 이유없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방세법(1981.12.31 법률 제3488호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 3488
  /-- [m1] 원문: "지방세법시행령(1981.12.31 대통령령 제10663호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 10663
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s14] 원문: "원고 법인 또는 지점의 업무에 직접 사용하기 위한 부동산취득의 등기가 아니라고 판단하고 있는바" -/
  f4 : w.basis = .metroCorp
  /-- [s12] 원문: "등록세 중과세에 관한 법리오해" -/
  f5 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 부동산취득의 등기는 원고 법인의 사업목적인 부동산매매업 수행을 위한 등기이지 원고 법인 또는 지점의 업무에 직접 사용하기 위한 부동산취득의 등기가 아니라고 판단하고 있는바, 기록에 의하여 살펴보면 위와 같은 원심조치에 수긍이 가고" -/
  a1 : ¬ w.ownUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f4
  have hd : ∀ n, 10663 ≤ n → ¬ decreeHas w n := by
    intro n hn h
    simp [decreeHas, hf.f2] at h
    omega
  intro hs
  rcases hs with (⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, ho⟩ | ⟨_, _, _, ho⟩) | ⟨_, ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, hon, _⟩ | ⟨_, _, ho⟩⟩
  · rw [hf.f5] at ht
    cases ht
  · exact hd 11751 (by decide) hon.1
  · exact ha.a1 ho
  · exact ha.a1 ho
  · rw [hf.f5] at ht
    cases ht
  · rcases hon with h | h
    · exact hd 21498 (by decide) h.1
    · exact hd 21498 (by decide) h.1
  · rcases hon with h | h
    · exact hd 11399 (by decide) h.1
    · exact hd 11399 (by decide) h.1
  · exact ha.a1 ho

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3488
    decreeBefore := some 10663 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누293-2 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s17] 원문: "위 건물의 기지인 위 각 대지자체의 취득등기는 등록세 중과세 대상이 되는 부동산의 취득등기라고 볼 수 없는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방세법(1981.12.31 법률 제3488호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 3488
  /-- [m1] 원문: "지방세법시행령(1981.12.31 대통령령 제10663호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 10663
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s16] 원문: "위 지방세법 제138조 제1항 제3호, 같은법시행령 제102조 제2항 소정의 등록세 중과세대상인 등기에 해당하고" -/
  f4 : w.basis = .metroCorp
  /-- [s16] 원문: "이를 초과하는 대지지분에 대한 등록세 및 방위세 부과처분" -/
  f5 : w.tax = .registration
  /-- [s16] 원문: "위 대지지분에 대하여 1979.5.22 원고 명의로 지분이전등기를 마친 사실" -/
  f6 : w.regDate = some 19790522

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "위 각 건물의 주된 사용목적이 위 원고 지점의 사무소등 고정재산으로 사용하기 위한 데에 있다고 보기는 어려운 바이니" -/
  a1 : ¬ w.ownUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f4
  have hd : ∀ n, 10663 ≤ n → ¬ decreeHas w n := by
    intro n hn h
    simp [decreeHas, hf.f2] at h
    omega
  intro hs
  rcases hs with (⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, ho⟩ | ⟨_, _, _, ho⟩) | ⟨_, ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, hon, _⟩ | ⟨_, _, ho⟩⟩
  · rw [hf.f5] at ht
    cases ht
  · exact hd 11751 (by decide) hon.1
  · exact ha.a1 ho
  · exact ha.a1 ho
  · rw [hf.f5] at ht
    cases ht
  · rcases hon with h | h
    · exact hd 21498 (by decide) h.1
    · exact hd 21498 (by decide) h.1
  · rcases hon with h | h
    · exact hd 11399 (by decide) h.1
    · exact hd 11399 (by decide) h.1
  · exact ha.a1 ho

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3488
    decreeBefore := some 10663
    regDate := some 19790522 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C82Nu293
