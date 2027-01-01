import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2004-05-14 선고 2003두3468 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-05-14_2003두3468.md` (sha256 `8311facc28dedb5d…`).
문장 대장: `docs/nts15/ledger/2003두3468.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2003Du3468

namespace I1

/-!
## 쟁점 2003두3468-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "신의성실의 원칙이나 금반언의 원칙에 위배된다고 할 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: investigation_statement, later_contest_deed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "증여세를 신고납부하면서 소외 1 등 2인 앞으로 증여를 원인으로 한 소유권이전등기를 경료하였고, 위 증여세에 대한 과세관청의 증액경정처분을 다투는 소송에서도 명의신탁 사실을 밝히지 않았으며, 세무조사를 받는 과정에서 소외 1 등 2인 앞으로의 증여사실을 확인하는 내용의 경위서를 작성하여 제출한 바 있다고 하더라도, 위와 같은 사정만으로는" -/
  f1 : w.betrayalGrounds = [.laterContest, .investigationStatement]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreach w := by
  exact no_taxpayer_of_harmless w (by simp [hf.f1, Conduct.harmless])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.laterContest, .investigationStatement] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2003Du3468
