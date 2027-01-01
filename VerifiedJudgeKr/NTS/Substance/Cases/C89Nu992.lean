import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1990-04-10 선고 89누992 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-10_89누992.md` (sha256 `96c98f6baef54697…`).
문장 대장: `docs/nts14/ledger/89누992.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C89Nu992

namespace I1

/-!
## 쟁점 89누992-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s8] 원문: "이 사건 부과처분을 취소하였는"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사업자등록도 위 소외인 명의가 아닌 원고 명의로" -/
  f1 : .holder ∈ w.titled
  /-- [s8] 원문: "소외인이 임차하는 사업장에 관한 임대차계약을 원고 명의로 체결하게 하였고 그에 따라 사업자등록도 위 소외인 명의가 아닌 원고 명의로 하게 된" -/
  f2 : w.nameAgreement
  /-- [s8] 원문: "고철도·소매업을 실제 영위하고 있던 소외인" -/
  f3 : .behind ∈ w.operated
  /-- [s8] 원문: "원고가 실제사업자임을 전제로 한 이 사건 부과처분" -/
  f4 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : NameLenderNotTaxpayer w := by
  exact ⟨hf.f2, hf.f1, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    nameAgreement := True,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C89Nu992
