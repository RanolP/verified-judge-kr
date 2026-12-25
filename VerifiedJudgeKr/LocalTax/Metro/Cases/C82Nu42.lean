import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1982-06-22 선고 82누42 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-06-22_82누42.md` (sha256 `d2dfaa4cd7e70767…`).
원심: 서울고등법원 1981-12-15 선고 81구456, precedent-kr `세무/하급심/서울고등법원_1981-12-15_81구456.md` (sha256 `5f466b9299c139fb…`).
문장 대장: `docs/metro13/ledger/82누42.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu42

namespace I1

/-!
## 쟁점 82누42-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fixed_asset_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "법인 등의 설립, 설치, 전입에 따른 부동산등기인가 또는 그 설립, 설치, 전입 이후의 부동산등기인가의 여부에" -/
  f3 : w.basis = .metroCorp
  /-- [s13] 원문: "이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f4 : w.tax = .registration
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a26] 원문: "같은법 시행령(1979. 4. 27. 공포 대통령령 제9,439호) 제102조 제2항"
  상급심이 수긍함: [s13] "중과세 대상이 된다고 하여 한 이 사건 등록세 과세처분을 위법이라고 한 원심판결은 정당하고" -/
  f5 : w.decreeAsOf = some 9439
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "서울특별시내에서 설립되어 1975. 3. 31. 설립등기를 마치고"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f6 : w.eventKind = .establishment ∧ w.eventDate = some 19750331 ∧ w.eventPlace = some .seoul
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "1979. 4.께 별지목록기재 상가 건물을 건축준공하여"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f7 : ∃ d, w.acqDate = some d ∧ 19790401 ≤ d ∧ d ≤ 19790430
  /-- [원심 서울고등법원 1981-12-15 선고 81구456 · a8] 원문: "1979. 12.께 그에 관한 소유권 보존등기를 함에 있어"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f8 : ∃ d, w.regDate = some d ∧ 19791201 ≤ d ∧ d ≤ 19791231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이는 법인이 직접 그 업무에 사용하는 고정재산적 성질의 부동산취득은 아니라고 할 것이며" -/
  a1 : ¬ w.ownUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  have hna : ¬ AfterScope w := by
    intro h
    rcases h with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, hu⟩ | ⟨_, _, _, hu⟩
    · rw [hf.f4] at ht
      cases ht
    · obtain ⟨_, hd⟩ := hon
      rcases hd with ⟨t, ht, hle⟩ | ⟨a, hq, hna⟩
      · obtain ⟨d, hr, _, hd2⟩ := hf.f8
        simp [taxDate, hf.f4, hr] at ht
        subst ht
        exact absurd (Nat.le_trans hle hd2) (by decide)
      · rw [hf.f5] at hq
        cases hq
        exact absurd hna (by decide)
    · exact ha.a1 hu
    · exact ha.a1 hu
  refine not_heavy_of_not_scope w hf.f3 (fun hs => hs.elim hna (fun hb => ?_))
  obtain ⟨⟨e, a, he, ha', hlt⟩, _⟩ := hb
  obtain ⟨d, hac, hd1, _⟩ := hf.f7
  rw [hf.f6.2.1] at he
  rw [hac] at ha'
  cases he
  cases ha'
  exact absurd (Nat.lt_of_le_of_lt hd1 hlt) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9439
    eventDate := some 19750331
    eventPlace := some .seoul
    acqDate := some 19790401
    regDate := some 19791201 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, ⟨19790401, rfl, by decide, by decide⟩, ⟨19791201, rfl, by decide, by decide⟩⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu42
