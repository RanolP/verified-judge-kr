import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2009-02-26 선고 2005다32418 (구상금)

원문: precedent-kr `민사/대법원/대법원_2009-02-26_2005다32418.md` (sha256 `90f156ce715c8030…`).
원심: 서울고등법원 2005-04-08 선고 2003나71626, precedent-kr `민사/하급심/서울고등법원_2005-04-08_2003나71626.md` (sha256 `ca05146e91ccc09e…`).
문장 대장: `docs/rehab152/ledger/2005다32418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2005Da32418

namespace I1

/-!
## 쟁점 2005다32418-1 — 보정용

법원의 결론: 공익채권이다
[s12] 원문: "이 사건 교통세가 구 회사정리법 제208조 제9호의 공익채권에 해당한다고 본 원심 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: extended_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 회사정리법 제208조 제9호" -/
  f1 : w.act = .cra
  /-- [s12] 원문: "이 사건 교통세" -/
  f2 : w.taxItem = some .transport
  /-- [s16] 원문: "서인천세무서장이 가지고 있던 이 사건 교통세" -/
  f3 : w.tax = true
  /-- [원심 서울고등법원 2005-04-08 선고 2003나71626 · a16] 원문: "2001. 9. 27. 인천지방법원으로부터 회사정리절차개시결정을 받고"
  상급심이 수긍함: [s12] "이 사건 교통세가 구 회사정리법 제208조 제9호의 공익채권에 해당한다고 본 원심 판단은 정당하고" -/
  f4 : w.commence = some 20010927
  /-- [원심 서울고등법원 2005-04-08 선고 2003나71626 · a18] 원문: "신고납부기한이 2001. 5. 31.인 교통세 67,882,000,000원, 특별소비세 4,208,000,000원, 위 각 조세에 부가하여 부과·징수되는 각 교육세 10,182,000,000원, 500,000,000원 등 합계 82,772,000,000원의 조세채무에 관하여 부담이 과중하다는 이유로 2001. 5. 22. 납부기한 연장신청을 하였고"
  상급심이 수긍함: [s12] "이 사건 교통세가 구 회사정리법 제208조 제9호의 공익채권에 해당한다고 본 원심 판단은 정당하고" -/
  f5 : ∃ n, w.dueOn = some (.extended 20010531 20010522 n)
  /-- [원심 서울고등법원 2005-04-08 선고 2003나71626 · a20] 원문: "교통세 27,590,000,000원(이하 '이 사건 교통세'라 한다.)의 납부기한을 2001. 10. 4."
  상급심이 수긍함: [s12] "이 사건 교통세가 구 회사정리법 제208조 제9호의 공익채권에 해당한다고 본 원심 판단은 정당하고" -/
  f6 : ∃ o a, w.dueOn = some (.extended o a 20011004)

theorem holding (w : World) (hf : Findings w) : CommonClaim w := by
  obtain ⟨n, h5⟩ := hf.f5
  obtain ⟨o, a, h6⟩ := hf.f6
  have h7 : n = 20011004 := by
    rw [h5] at h6; injection h6 with h6; injection h6
  subst h7
  refine common_of_tax w ⟨?_, ?_⟩
  · simp only [ListedTax, hf.f2]
    exact Or.inl hf.f1
  · simp only [NotDue, h5, hf.f4]
    exact Or.inl (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    tax := true
    taxItem := some .transport
    commence := some 20010927
    dueOn := some (.extended 20010531 20010522 20011004) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2005Da32418
