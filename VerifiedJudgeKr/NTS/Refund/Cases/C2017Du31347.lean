import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2022-03-31 선고 2017두31347 (법인세징수처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2022-03-31_2017두31347.md` (sha256 `4493cca2ec5322a0…`).
문장 대장: `docs/nts45/ledger/2017두31347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du31347

namespace I1

/-!
## 쟁점 2017두31347-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s25] 원문: "원고 다우코닝코리아의 경정청구를 후발적 경정청구로서 적법하다고 볼 수 없다는 취지로 판단하였다"

**미증명** (vocab_gap): 유일한 판단 전제(¬ Ground w, "후발적 경정청구 사유가 없으므로")가 이 쟁점의 결론이다. 청구인이 사유로 든 원천징수 법인세 납부고지가 제2항 제2호의 "귀속을 제3자에게로 변경시키는 결정 또는 경정"인지를 가를 원시 사실이 World에 없어, 사실에서는 사유 부존재를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2013. 9. 10. 피고에게 이 사건 증권거래세의 환급을 구하는 취지의 경정청구를 하였다" -/
  f1 : w.claimDate = some 20130910
  /-- [s18] 원문: "이 사건 증권거래세의 환급을 구하는 취지의 경정청구" -/
  f2 : w.levy = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130910
    levy := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du31347
