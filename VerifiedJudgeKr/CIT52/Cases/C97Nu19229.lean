import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1998-07-24 선고 97누19229 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-24_97누19229.md` (sha256 `ee41b97498eacbe9…`).
문장 대장: `docs/cit52/ledger/97누19229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C97Nu19229

namespace I1

/-!
## 쟁점 97누19229-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "법인소득에 대한 조세의 부담을 부당히 감소시킨 경우에 해당한다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면 원심의 위와 같은 인정 및 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s10] 원문: "R.J.R.이 제조하는 담배를 A.P.I.를 통하여 수입하여 이를 국내도매상에게 판매해 온 사실" -/
  f2 : w.form = .purchase
  /-- [s10] 원문: "알제이레이놀즈 타바코 인터내셔날 아시아 퍼시픽사(R. J. Reynolds Tobacco International Asia Pacific Inc., 이하 A.P.I.라고 한다)가 전액 출자하여 설립한 내국법인으로서" -/
  f3 : ∃ h : Holding, h.permille = some 1000 ∧ Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "법인세법시행령 제46조 제2항 제4호 소정의 자산을 시가를 초과하여 매입한 경우" -/
  a1 : Above w
  /-- [s10] 원문: "객관적으로 보아 경제적 합리성이 없는 비정상적인 것" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨h, hp, hm⟩ := hf.f3
  refine ⟨Or.inl ⟨.shareholder h, hm, ?_⟩, ?_, ha.a2⟩
  · simp [TieQualifies, NotSmall, hp]
  · simp only [TypeMet, hf.f2]
    exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .purchase
    price := 2
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    tiesFromTaxpayer := [.shareholder { permille := some 1000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨{ permille := some 1000 }, rfl, by simp [model]⟩⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C97Nu19229
