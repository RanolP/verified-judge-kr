import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2005-07-15 선고 2003두5754 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-07-15_2003두5754.md` (sha256 `2bb8eb439f1eecae…`).
문장 대장: `docs/vat3/ledger/2003두5754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2003Du5754

namespace I1

/-!
## 쟁점 2003두5754-1 — 보정용

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s20] 원문: "그 구성원에 불과한 원고들에게 부가가치세를 부과한 이 사건 처분이 위법하다고 판단한 결론에 있어서는 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "조합 명의로 일반분양하고" -/
  f1 : w.supplier = some .organization
  /-- [s13] 원문: "서울특별시 관악구청장으로부터 인가를 받아 설립된 사실" -/
  f2 : w.orgAuthorizedOrRegistered = true
  /-- [s12] 원문: "1995. 3. 7." -/
  f3 : w.orgEstablished = some 19950307

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 주택조합은 이른바 비법인사단으로" -/
  a1 : w.unincorporated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable w := by
  have hsep : SeparateEntity w :=
    Or.inl ⟨ha.a1, Or.inr ⟨hf.f2, Or.inr ⟨19950307, hf.f3, by decide⟩⟩⟩
  refine not_liable_of_not_supplies (fun h => ?_) (by simp [hf.f1])
  cases h <;> simp_all [hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .organization
    orgAuthorizedOrRegistered := true
    orgEstablished := some 19950307
    unincorporated := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2003Du5754
