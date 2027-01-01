import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-09-10 선고 95누7239 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-10_95누7239.md` (sha256 `516cda2759ae398d…`).
문장 대장: `docs/nts15/ledger/95누7239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu7239

namespace I1

/-!
## 쟁점 95누7239-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s15] 원문: "신의성실의 원칙에 위배된 것이라고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: later_contest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부동산을 소외 회사에게 매도한 것처럼 부동산매매계약서를 작성하여 과세관청에 제출하고, 소외 회사의 회계장부상으로도 이 사건 부동산을 자산으로 그 대금 일부를 위 이대흥에 대한 미지급금으로 각 계상하였다가 소외 회사의 청산 중에 이 사건 부동산이 소외 회사에 명의신탁된 것이라고 하여 명의신탁 해지를 원인으로 한 소유권이전등기를 경료하였고, 그 후 원고가 이 사건 과세처분에 대한 쟁송에서 같은 주장을 하였다" -/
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

end VJK.NTS.GoodFaith.Cases.C95Nu7239
