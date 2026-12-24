import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2024-04-12 선고 2022두62208 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2022두62208.md` (sha256 `ccc7950ecca6e452…`).
문장 대장: `docs/gift2/ledger/2022두62208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2022Du62208

namespace I1

/-!
## 쟁점 2022두62208-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s37] 원문: "제4조 제1항 제6호에 따라 증여세를 과세할 수 없다고 본 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: limit_cb_source
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "제4조 제1항 제4호, 제6호에 따라 이 사건 조항을 준용하여 증여세를 부과할 수 있다는 예비적 처분사유를 추가" -/
  f1 : w.grounds = [.cbOverAllot, .similar]
  /-- [s10] 원문: "분리형 신주인수권부사채" -/
  f2 : w.deal = .convertibleBond
  /-- [s10] 원문: "△△△에 이 사건 신주인수권부사채를 발행하였다" -/
  f3 : w.viaIntermediary
  /-- [s11] 원문: "원고에게 5억 원, 권면액 50억 원의 신주인수권증권을 소외 1에게" -/
  f4 : ¬ w.directFromIssuer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "인수인으로부터 신주인수권증권을 취득한 것이 아닌 거래" -/
  a1 : ¬ w.resellPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  have nf : ¬ AcquiredFromIssuer w := by
    rintro (hd | ⟨_, hr⟩)
    · exact hf.f4 hd
    · exact ha.a1 hr
  refine Or.inr (Or.inr ⟨by simp [hf.f1], ?_⟩)
  intro g hg h
  simp [hf.f1] at hg
  rcases hg with rfl | rfl
  · exact nf h.2
  · exact h.2 (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f2, nf⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.cbOverAllot, .similar], deal := .convertibleBond, viaIntermediary := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2022Du62208
