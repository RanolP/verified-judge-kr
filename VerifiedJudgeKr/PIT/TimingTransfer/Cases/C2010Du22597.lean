import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2012-05-09 선고 2010두22597 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두22597.md` (sha256 `8d299921c52e3c60…`).
문장 대장: `docs/pit39/ledger/2010두22597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2010Du22597

namespace I1

/-!
## 쟁점 2010두22597-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 대법원은 판결 확정 전에는 공탁금 권리자로 인정받을 수 없었다는 이유로 판결 확정일을 귀속시기로 보았다. 일반 법리(s9)는 관리·지배, 객관화 정도, 납세자금 확보시기를 함께 고려하는 종합 판단이고, 판결 확정일에 귀속된다는 말은 이 사건 적용 문장(s13·s14)에만 있어 규칙으로 만들지 않았다(참조한 2010두9372는 원문 미확인, 같은 내용의 시행령 제162조 제1항 제7호 단서는 2015. 2. 3. 신설이라 이 사건에 적용되지 않는다). disputedClaim의 요건(분쟁이 명백히 부당하지 않음)은 판결문에 없어 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지를 수용하면서" -/
  f1 : w.item = Item.capital
  /-- [s12] 원문: "그 판결은 2010. 5. 13. 확정" -/
  f2 : w.litigationFinal = some 20100513
  /-- [s15] 원문: "신고불성실가산세와 납부불성실가산세를 부과한 이 사건 처분" -/
  f3 : w.disp = true
  /-- [s15] 원문: "2005. 5. 1.부터 5. 31.까지 이 사건 토지의 양도로 인한 양도소득과세표준 확정신고" -/
  f4 : w.year = some 2004

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.capital
    litigationFinal := some 20100513
    disp := true
    year := some 2004 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2010Du22597
