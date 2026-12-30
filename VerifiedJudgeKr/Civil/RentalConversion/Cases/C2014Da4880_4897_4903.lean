import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2014-06-26 선고 2014다4880_4897_4903 (승낙의의사표시·승낙의의사표시·승낙의의사표시)

원문: precedent-kr `민사/대법원/대법원_2014-06-26_2014다4880_4897_4903.md` (sha256 `c368fd0df433417b…`).
문장 대장: `docs/rent21/ledger/2014다4880_4897_4903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2014Da4880_4897_4903

namespace I1

/-!
## 쟁점 2014다4880_4897_4903-1 — 보정용

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s14] 원문: "우선분양전환권이 소멸하였다고 볼 여지가 많다"

**미증명** (court_undetermined): 대법원은 "소멸하였다고 볼 여지가 많다"고 하여 파기환송했을 뿐 소멸을 확정하지 않았다. 짧은 신청기간을 정한 공고가 6개월을 세는 적법한 안내·통보인지가 다툰 점이라 noticeDate(2010. 10. 22.)를 받으면 순환이고, 매각일도 "2012. 6."로만 적혀 있다. 실질적으로 6개월 이상 기회를 보장했다는 법리도 규칙에 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "여수시장은 2010. 10. 12. 이 사건 임대아파트 1,392세대 가운데 원고들이 포함된 1,155세대에 대하여 분양전환가격을 정하여 이 사건 분양전환을 승인한 사실" -/
  f1 : w.approvalDate = some 20101012
  /-- [s13] 원문: "‘분양전환가격’을 문제 삼아 분양전환신청을 하지 않고 있다가 이 사건 소를 제기한 사실" -/
  f2 : w.tenantDeclined = some true
  /-- [s13] 원문: "제3자에게 이 사건 임대아파트를 일반분양한 사실" -/
  f3 : w.soldToThird = some true
  /-- [s14] 원문: "원고들은 임대주택법 제21조 제7항이 정한 6개월 이상" -/
  f4 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approvalDate := some 20101012
    tenantDeclined := some true
    soldToThird := some true
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2014Da4880_4897_4903
