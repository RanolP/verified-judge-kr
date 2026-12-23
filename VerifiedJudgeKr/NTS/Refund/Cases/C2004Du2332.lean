import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2005-01-27 선고 2004두2332 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-01-27_2004두2332.md` (sha256 `7685cdcafb9289d9…`).
문장 대장: `docs/nts45/ledger/2004두2332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2004Du2332

namespace I1

/-!
## 쟁점 2004두2332-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s18] 원문: "이 사건 합의가 후발적 경정청구 사유 중의 하나인 ‘당해 계약의 성립 후 부득이한 사유로 인하여 해제된 때’에 해당한다는 원고의 주장을 배척하는 취지도 포함되어 있다고 볼 것이어서"

**미증명** (rule_gap): 법원이 사유 해당을 부정한 이유는, 이 사건 합의가 거래가 모두 이행된 뒤에 한 새로운 약정으로서 장래에 향해서만 효력이 있고 거래시로 소급하지 않으며(s14), 이미 성립한 조세법률관계를 사후 약정으로 바꿀 수 없다는 것(s15)이다. 규칙에는 이 법리를 담은 명제가 없다. 합의를 해제(.rescissionLater)로 옮기면 법원의 인정(해제가 아닌 새 약정)과 어긋나고, 그렇게 옮기더라도 규칙이 부정에 쓰는 요건(aboutBasis, unavoidable, AfterDue, 법인세의 특별한 사정 laterYearOffset) 가운데 어느 것이 빠졌는지 말하는 구절이 없다(s18은 시행령 제2호 후단 해당 주장 전체를 배척했다고만 한다). 그 밖의 사건(.other)으로 보더라도 '준하는 사유'(similar)에 관한 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 1999 사업연도의 법인세 납세의무" -/
  f1 : w.taxYear = some 1999
  /-- [s15] 원문: "이 사건 1999 사업연도의 법인세 납세의무" -/
  f2 : w.levy = .corporate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 1999
    levy := .corporate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2004Du2332
