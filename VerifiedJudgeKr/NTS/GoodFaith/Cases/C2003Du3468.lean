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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "대림동 토지에 관하여 원고의 아들들인 소외 1과 소외 2(이하 '소외 1 등 2인'이라 한다) 앞으로 증여를 원인으로 한 소유권이전등기가 마쳐진" -/
  f1 : w.betrayalGrounds = [.laterContest]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreach w := by
  exact no_taxpayer_of_laterContest w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2003Du3468
