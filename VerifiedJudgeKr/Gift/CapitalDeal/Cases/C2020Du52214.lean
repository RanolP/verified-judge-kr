import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2022-11-10 선고 2020두52214 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-11-10_2020두52214.md` (sha256 `88f5ea9de9fe8de1…`).
문장 대장: `docs/gift38/ledger/2020두52214.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du52214

namespace I1

/-!
## 쟁점 2020두52214-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s23] 원문: "이 사건 거래가 구 상증세법 제45조의3에 의한 증여세 과세요건을 충족하였다는 원심의 결론은 정당"

**미증명** (rule_gap): 간접보유자의 지배주주 해당 여부, 자기증여, 시행령 효력, 추가 과세요건 필요 여부가 쟁점이다. 규칙은 제45조의3의 거래비율·보유비율 요건과 이익 산식을 담지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "헬스케어로부터 일정한 이익" -/
  f1 : w.basis = some .relatedSales
  /-- [s13] 원문: "2012. 12. 31." -/
  f2 : w.giftDate = some 20121231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales
    giftDate := some 20121231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020두52214-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s23] 원문: "이 사건 거래가 구 상증세법 제45조의3에 의한 증여세 과세요건을 충족하였다는 원심의 결론은 정당"

**미증명** (rule_gap): 간접보유자의 지배주주 해당 여부, 자기증여, 시행령 효력, 추가 과세요건 필요 여부가 쟁점이다. 규칙은 제45조의3의 거래비율·보유비율 요건과 이익 산식을 담지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "헬스케어로부터 일정한 이익" -/
  f1 : w.basis = some .relatedSales
  /-- [s13] 원문: "2013. 12. 31." -/
  f2 : w.giftDate = some 20131231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .relatedSales
    giftDate := some 20131231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2020Du52214
