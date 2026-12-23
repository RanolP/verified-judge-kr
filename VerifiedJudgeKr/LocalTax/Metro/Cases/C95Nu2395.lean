import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1995-06-16 선고 95누2395 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-16_95누2395.md` (sha256 `c72b441385be4429…`).
문장 대장: `docs/metro13/ledger/95누2395.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C95Nu2395

namespace I1

/-!
## 쟁점 95누2395-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "이러한 원심의 판단은 당원의 위와 같은 견해에 따른 것으로 정당하고"

**미증명** (rule_gap): 1984. 4. 6.~1993. 12. 31.의 주택건설사업은 구 시행령 제101조 제1항 제5호가 '취득 후 3년 이내 착공분'만 제외 업종에 넣는 구조인데 규칙은 이를 옮기지 않았다(`NotUsedInTime` 주석). 이 판결의 법리(취득한 토지 일부를 인접 토지와 교환해 한 단지로 3년 이내 착공한 경우도 원래 토지에 착공한 것과 같다)도 규칙에 없다. 판결문에는 제외 업종·직접 사용을 따로 말하는 판단 구절이 없고 '중과대상에서 배제된다'는 결론뿐이어서 `ExemptUse w`의 전제를 받을 수 없다. 처분 근거 조항, 설립 등 계기, 부동산 소재지 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "등록세를 중과한 피고의 이 사건 부과처분" -/
  f4 : w.tax = .registration
  /-- [s10] 원문: "주택건설촉진법 제6조에 의하여 등록된 주택건설사업자인 원고가 1992.8.10. 주택건설용으로 취득한" -/
  f5 : w.housing = true
  /-- [s10] 원문: "주택건설촉진법 제6조에 의하여 등록된 주택건설사업자인 원고가 1992.8.10. 주택건설용으로 취득한" -/
  f6 : w.acqDate = some 19920810

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    housing := true
    acqDate := some 19920810 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C95Nu2395
