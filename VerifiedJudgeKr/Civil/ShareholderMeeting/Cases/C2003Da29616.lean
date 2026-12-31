import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-04-27 선고 2003다29616 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2004-04-27_2003다29616.md` (sha256 `0768634671f731f9…`).
문장 대장: `docs/shmeet376/ledger/2003다29616.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2003Da29616

namespace I1

/-!
## 쟁점 2003다29616-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s13] 원문: "위 주주총회의 감자결의에는 결의방법상의 하자가 있고 이는 감자무효의 소의 원인이 된다"

이 판결이 스스로 세운 법리로 증명함: proxy_extra_paper
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주주총회에서의 감자안건에 관한 의결권을 위임받았음" -/
  f1 : w.matter = some .capitalReduction
  /-- [s12] 원문: "신분증의 사본 등이 첨부되지 아니한 위임장(단 팩스로 출력된 위임장 제외)" -/
  f2 : w.proxyPaper = some .original
  /-- [s13] 원문: "다른 일부 소액주주들을 위한 원고 등의 대리권 증명에 신분증의 사본 등을 요구하면서 그 접수를 거부하여" -/
  f3 : w.refusedForExtra = some true

theorem holding (w : World) (hf : Findings w) : w.special ∨ CancelGround w := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f2, hf.f3, h⟩)))))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .capitalReduction
    proxyPaper := some .original
    refusedForExtra := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다29616-2 — 보정용

법원의 결론: 문제된 의결권은 행사할 수 없다
[s19] 원문: "원본이 아닌 팩스본인 1,888,031주에 관한 위임장은 그 효력이 없음을 전제로 이 부분 주식을 출석주식 수에서 제외하여야 한다고 판단한 것은 위 법리를 따른 것으로서 옳고"

이 판결이 스스로 세운 법리로 증명함: proxy_fax, proxy_original
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주주총회에서의 감자안건에 관한 의결권을 위임받았음" -/
  f1 : w.matter = some .capitalReduction
  /-- [s19] 원문: "원본이 아닌 팩스본인 1,888,031주에 관한 위임장" -/
  f2 : w.proxyPaper = some .fax

theorem holding (w : World) (hf : Findings w) : w.special ∨ ProxyPaperLacking w := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr ⟨Or.inr hf.f2, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .capitalReduction
    proxyPaper := some .fax }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2003Da29616
