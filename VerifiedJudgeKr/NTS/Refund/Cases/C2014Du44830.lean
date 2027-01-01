import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2015-03-12 선고 2014두44830 (주세등경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-12_2014두44830.md` (sha256 `1ad9511fe1693262…`).
문장 대장: `docs/nts45/ledger/2014두44830.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2014Du44830

namespace I1

/-!
## 쟁점 2014두44830-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s16] 원문: "원심의 이러한 조치는 정당하고, 거기에 수입 주류의 주세에 대한 경정청구기간 등에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: customs_period, expired_refusal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고의 이 사건 각 수입 주류에 관한 납세신고일자가 2008. 8. 22.부터 2009. 1. 9.까지이고" -/
  f1 : w.customsDecl = some 20090109
  /-- [s15] 원문: "2011. 3. 11.에야 경정청구를 한 사실" -/
  f2 : w.claimDate = some 20110311
  /-- [s15] 원문: "피고가 2011. 4. 5. 그 경정청구를 거부하는 회신을 한 사실" -/
  f3 : w.refused = some true

theorem holding (w : World) (hf : Findings w) : RefusalNotDisposition w := by
  exact ⟨hf.f3, Or.inr ⟨_, _, hf.f1, hf.f2, by decide, by decide, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    customsDecl := some 20090109
    claimDate := some 20110311
    refused := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2014Du44830
