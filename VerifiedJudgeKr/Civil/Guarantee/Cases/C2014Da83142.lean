import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2015-03-26 선고 2014다83142 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2015-03-26_2014다83142.md` (sha256 `b53ad40e1d818c3d…`).
문장 대장: `docs/guar428/ledger/2014다83142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2014Da83142

namespace I1

/-!
## 쟁점 2014다83142-1 — 보정용

법원의 결론: 보증인 보호를 위한 특별법이 적용되지 않는다
[s13] 원문: "원고의 주장을 배척한 것은 정당하고, 거기에 보증인보호법의 적용 대상에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 다툰 점이 이 근저당권설정계약이 보증계약인지이고, 그 답이 곧 보증채무를 지는 약정인지(personal)다. 구절은 계약의 이름만 말하고, 담보물의 한도에서만 책임진다는 설명은 법리 문장에만 있다. 물상보증이면 특별법이 적용되지 않는다는 것까지만 증명한다.
-/

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World)  : w.personal = false → ¬ SpecialRegime w := by
  exact not_special_of_collateral w

#assert_no_extra_axioms partial_holding

end I1

end VJK.Civil.Guarantee.Cases.C2014Da83142
