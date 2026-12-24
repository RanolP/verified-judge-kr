import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2016-04-28 선고 2015두59259 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-04-28_2015두59259.md` (sha256 `9a22db60bd72fe2c…`).
문장 대장: `docs/nts47/ledger/2015두59259.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2015Du59259

namespace I1

/-!
## 쟁점 2015두59259-1 — 검증용(사후 검증)

법원의 결론: 위법
[s12] 원문: "과소신고가산세의 예외사유에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: valuationException
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 과소신고가산세를 원고들에게 부과한 사실" -/
  f1 : w.kind = some .underReport
  /-- [s10] 원문: "상속세를 신고한 사실" -/
  f2 : w.inheritanceOrGift = some true
  /-- [s10] 원문: "상속세 및 증여세법 제60조 제3항 등에 따른 보충적 평가방법을 적용하여 이 사건 상표권 가액을 4,630,270,873원으로 평가한 후" -/
  f3 : w.supplementaryValuationDiff = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고들은 영업권 등 양도대금 채권을 상속재산에 포함시켜 신고함으로써 피상속인이 소외 회사에 이 사건 상표권을 양도한 사실을 신고하였고" -/
  a1 : w.assetDeemedReported

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact h.2.2.2.2 hf.f1 ⟨hf.f2, hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    inheritanceOrGift := some true
    supplementaryValuationDiff := some true
    assetDeemedReported := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2015Du59259
