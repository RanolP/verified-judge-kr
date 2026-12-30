import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2021-01-28 선고 2019다207141 (매매대금)

원문: precedent-kr `민사/대법원/대법원_2021-01-28_2019다207141.md` (sha256 `a391aaed962b625d…`).
원심: 부산지방법원 2019-01-09 선고 2018나46148, precedent-kr `민사/하급심/부산지방법원_2019-01-09_2018나46148.md` (sha256 `813594273f19515d…`).
문장 대장: `docs/guar428/ledger/2019다207141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019Da207141

namespace I1

/-!
## 쟁점 2019다207141-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "석명권 행사를 게을리하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 보증기간이 3년으로 간주된다는 원심 판단은 전제로 두었으나, 보증기간 안에 생긴 채무가 그 뒤의 변제로 모두 소멸했는지(변제충당)를 심리하지 않았다는 이유로 파기환송해 피고의 책임 유무를 정하지 않았다. 보증기간 안의 채무가 남았는지와 변제충당은 이 영역의 어휘에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고는 2009. 8. 6. 이 사건 거래약정에 따른 소외인의 채무를 3,000만 원의 한도에서 연대보증한 사실" -/
  f1 : w.madeOn = 20090806
  /-- [s11] 원문: "소외인의 채무를 3,000만 원의 한도에서 연대보증한" -/
  f2 : w.personal = true
  /-- [s11] 원문: "이 사건 연대보증약정은 기간의 정함이 없는 경우에 해당하여" -/
  f3 : w.periodAgreed = false
  /-- [s11] 원문: "소외인의 원고에 대한 거래대금채무" -/
  f4 : w.moneyDebt = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.renewed = false → presumedEnd w = 20120806 := by
  intro hr
  simp [presumedEnd, presumedYears, yearsEnd, leap, Date.year, hr, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20090806 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2019Da207141
