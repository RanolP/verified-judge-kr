import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2014-12-11 선고 2012두27183 (부가가치세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-12-11_2012두27183.md` (sha256 `99b72f0ea73e7d5e…`).
문장 대장: `docs/nts45/ledger/2012두27183.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du27183

namespace I1

/-!
## 쟁점 2012두27183-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s14] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유로 주장하는 바와 같이 경정청구권의 행사 주체 등에 관한 법리를 오해한 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: no_right_no_disposition, taxpayer_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "주식회사 참원에셋으로부터 이 사건 부가가치세 환급금반환채권을 전부받은 채권자이며 주식회사 참원에셋에 대한 공사대금 등 채권자인 원고" -/
  f1 : w.claimant = .creditor
  /-- [s13] 원문: "원고의 경정청구를 반려한 이 사건 거부처분" -/
  f2 : w.refused = some true

theorem holding (w : World) (hf : Findings w) : RefusalNotDisposition w := by
  refine ⟨hf.f2, Or.inl ⟨(no_standing_of_outsider w (Or.inl hf.f1)).1, (no_standing_of_outsider w (Or.inl hf.f1)).2, ?_⟩⟩
  intro h
  exact absurd (hf.f1.symm.trans h.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimant := .creditor
    refused := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du27183
