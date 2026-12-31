import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2011-11-24 선고 2010두13807 (양도소득세경정청구에 대한 거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-11-24_2010두13807.md` (sha256 `990f35a23c441d0f…`).
문장 대장: `docs/pit_onehouse/ledger/2010두13807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2010Du13807

namespace I1

/-!
## 쟁점 2010두13807-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s40] 원문: "이 사건 입주권의 양도는 1세대 1주택의 양도소득세 비과세 요건에 해당하지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: right_sale_other_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 소득세법(2006. 12. 30. 법률 제8144호로 개정되기 전의 것) 제94조 제1항" -/
  f1 : w.lawBefore = some 8144
  /-- [m3] 원문: "구 소득세법 시행령(2005. 5. 31. 대통령령 제18850호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 18850
  /-- [s12] 원문: "2006. 12. 28. 그 중 이 사건 제1주택에 대한 부분(이하 ‘이 사건 입주권’이라 한다)을 양도한 후" -/
  f3 : w.transfer = some 20061228
  /-- [s12] 원문: "원고는 이 사건 제1, 2주택에 대하여 각 조합원입주권을 취득하였는데, 2006. 12. 28. 그 중 이 사건 제1주택에 대한 부분(이하 ‘이 사건 입주권’이라 한다)을 양도한 후" -/
  f4 : w.subject = .memberRight
  /-- [s40] 원문: "원고는 양도일 현재 이 사건 제2주택에 대한 다른 조합원입주권을 보유하고 있어" -/
  f5 : ∃ ap, w.others = [{ kind := .memberRight, approval := ap }]
  /-- [s11] 원문: "2006. 12. 28. 관리처분계획인가를 받았다" -/
  f6 : ∀ o, o ∈ w.others → o.approval = some 20061228

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w ∧ RightSaleDenied w := by
  obtain ⟨ap, hl⟩ := hf.f5
  have hap := hf.f6 { kind := .memberRight, approval := ap } (by simp [hl])
  simp at hap
  subst hap
  refine ⟨?_, by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], hf.f4, { kind := .memberRight, approval := some 20061228 }, 20061228, by simp [hl], rfl, Or.inl rfl, hf.f3, by simp [Holding.heldAt]⟩
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { kind := .memberRight, approval := some 20061228 }
  · refine ⟨by simp [hl], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, LawOn, Holding.heldAt, hf.f1, hf.f3]
    · intro o' ho' _
      simpa [hl] using ho'
  · simp [TempOk, SpecialOk, MarriageOk, MergeOk, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8144
    decreeBefore := some 18850
    transfer := some 20061228
    subject := .memberRight
    others := [{ kind := .memberRight, approval := some 20061228 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2010Du13807
