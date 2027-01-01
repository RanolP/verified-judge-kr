import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 2022-12-13 선고 2022누49221 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_2022-12-13_2022누49221.md` (sha256 `0ec107ce53709f15…`).
문장 대장: `docs/pit_onehouse/ledger/2022누49221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2022Nu49221

namespace I1

/-!
## 쟁점 2022누49221-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택이나 고가주택이어서 기준금액 초과분만 과세한다
[s75] 원문: "이 사건 양도는 ‘1세대 1주택’의 양도에 해당한다고 보아야 할 것임에도, 피고가 그와 다른 전제에서 ‘1세대 3주택’의 양도로 보아 중과세율을 적용한 이 사건 처분은 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2018. 12. 31. 법률 제16104호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 16104
  /-- [m1] 원문: "구 소득세법 시행령(2018. 2. 13. 대통령령 제28637호로 개정되기 전의 것) 제167조의3 제1항 제1호" -/
  f2 : w.decreeBefore = some 28637
  /-- [s11] 원문: "서울 송파구 (주소 1 생략)(이하 ‘이 사건 주택’이라 한다)" -/
  f3 : w.subject = .house
  /-- [s11] 원문: "2018. 3. 12. 이를 원인으로 하는 소유권이전등기를 마친 후(이하 ‘이 사건 양도’라 한다)" -/
  f4 : w.transfer = some 20180312
  /-- [s11] 원문: "소외 1은 1984. 9. 15. 서울 송파구 (주소 1 생략)(이하 ‘이 사건 주택’이라 한다)에 관하여 1982. 2. 27. 자 매매를 원인으로 한 소유권이전등기를 마친 후" -/
  f5 : ∃ a, w.acquired = some a ∧ 19820227 ≤ a ∧ a ≤ 19840915
  /-- [s11] 원문: "2018. 1. 10. 소외 2, 소외 3에게 20억 원에 매도하고" -/
  f6 : w.price = some 2000000000
  /-- [s19] 원문: "원고는 2013. 7. 31. 제1오피스텔에 관하여 2013. 7. 30. 자 매매(거래가액 5,650만 원)를 원인으로 하는 소유권이전등기를 마친 다음, 2019. 5. 22. 소외 5에게 대금 4,000만 원에 매도하여 2019. 6. 4. 소유권이전등기를 마쳐주었다" -/
  f7 : ∃ r, { kind := .building, owner := .spouse, how := .bought, acquired := some 20130731, disposed := some 20190604, registeredHouse := r } ∈ w.others
  /-- [s18] 원문: "원고는 2001. 6. 15. 제2오피스텔에 관하여 2001. 5. 28. 자 매매를 원인으로 소유권이전등기를 마친 다음, 2019. 5. 14. 소외 4에게 이를 4,000만 원에 매도하여 2019. 5. 29. 소유권이전등기를 마쳐주었다" -/
  f8 : ∃ r, { kind := .building, owner := .spouse, how := .bought, acquired := some 20010615, disposed := some 20190529, registeredHouse := r } ∈ w.others
  /-- [s71] 원문: "원고는 이 사건 양도 당시 이 사건 오피스텔 외에도 그와 면적 및 구조가 완전히 동일한 ○○○○○(호수 생략)도 소유하고 있었는데, 이 사건 양도 당시 임차인인 소외 12가 주로 지방에서 거주하면서 수도권에 간판과 도색 관련 일거리가 있을 때 사용하고자 그곳에 공구와 작업도구 등을 보관해 놓았다는 취지로 진술함에 따라, 피고도 이를 소득세법상 주택에 해당하지 않는다고 보았던 사실" -/
  f9 : ∀ o, o ∈ w.others → ∃ r, o = { kind := .building, owner := .spouse, how := .bought, acquired := some 20130731, disposed := some 20190604, registeredHouse := r } ∨ o = { kind := .building, owner := .spouse, how := .bought, acquired := some 20010615, disposed := some 20190529, registeredHouse := r }
  /-- [s15] 원문: "지상 3층부터 9층까지는 각 ‘업무시설(오피스텔)’이다" -/
  f10 : ∀ o, o ∈ w.others → o.registeredHouse = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s74] 원문: "이 사건 양도 당시 이 사건 오피스텔을 모두 사실상 주거용으로 사용하였다고 단정할 수 없는 이상" -/
  a1 : ∀ o, o ∈ w.others → w.useUnclear o

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExcessOnly w := by
  obtain ⟨a0, ha0, hlo, hhi⟩ := hf.f5
  refine ⟨⟨by simp [SubjectOk, hf.f3], Or.inl ?_, 20180312, Or.inl ⟨hf.f4, Or.inl (by simp [hf.f3])⟩, ?_⟩, ?_⟩
  · intro o ho hc
    have hr := hf.f10 o ho
    have hu := ha.a1 o ho
    have hk : o.kind = .building := by
      obtain ⟨r, h | h⟩ := hf.f9 o ho <;> rw [h]
    have hh := hc.2.1
    simp only [IsHouse, hk] at hh
    rcases hh.2 with ⟨_, h | h⟩ | ⟨h, _⟩
    · rw [hr] at h
      simp at h
    · exact h.1 hu
    · exact h (by simp [LawOn, hf.f1, hf.f4])
  · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, ⟨a0, Or.inl ha0, Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)⟩, ?_, ?_⟩)))
    · simp [On, hf.f2, hf.f4]
    · exact Or.inr (Or.inr (Or.inl ⟨a0, ha0, Nat.le_trans hhi (by decide)⟩))
    · exact Or.inl (by simp [Off, hf.f2, hf.f4])
  · exact ⟨2000000000, hf.f6, Or.inr (Or.inl ⟨by simp [On, hf.f2, hf.f4], by simp [LawOff, hf.f1, hf.f4], by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16104
    decreeBefore := some 28637
    transfer := some 20180312
    acquired := some 19840915
    price := some 2000000000
    others := [{ kind := .building, owner := .spouse, how := .bought, acquired := some 20130731, disposed := some 20190604, registeredHouse := some false }, { kind := .building, owner := .spouse, how := .bought, acquired := some 20010615, disposed := some 20190529, registeredHouse := some false }]
    useUnclear := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2022Nu49221
