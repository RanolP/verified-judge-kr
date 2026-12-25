import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2000-09-29 선고 97누18462 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-29_97누18462.md` (sha256 `98b5dc94e731fc5f…`).
문장 대장: `docs/nts14/ledger/97누18462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C97Nu18462

namespace I1

/-!
## 쟁점 97누18462-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s10] 원문: "원심이 그 판시 사실에 터잡아"

이 판결이 스스로 세운 법리로 증명함: bond_issuer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원리금 지급을 전적으로 책임지기로 약정한" -/
  f1 : .holder ∈ w.issuedBonds
  /-- [s8] 원문: "이를 영풍산업에게 대여하면서 대여기간을 1996. 4. 12.까지, 이율은 사채 이율과 동일한 연 11%로 정하고, 사채발행과 관련한 수수료 등 제반비용을 영풍산업이 부담하도록 하였으며, 원고는 이를 관계회사 대여금으로" -/
  f2 : .holder ∈ w.lentToRelated
  /-- [s8] 원문: "1993. 4. 13." -/
  f3 : w.date = some 19930413
  /-- [s8] 원문: "지급이자를 손금불산입하고, 인정이자 상당액을 익금산입한 피고의 조치" -/
  f4 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : BondIssuerLentToRelated w := by
  exact ⟨hf.f1, hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuedBonds := [.holder],
    lentToRelated := [.holder],
    date := some 19930413,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C97Nu18462
