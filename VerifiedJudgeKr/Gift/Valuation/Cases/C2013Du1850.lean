import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2013-06-13 선고 2013두1850 (증여세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-13_2013두1850.md` (sha256 `eb98122839328a7a…`).
문장 대장: `docs/inh60/ledger/2013두1850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2013Du1850

namespace I1

/-!
## 쟁점 2013두1850-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s15] 원문: "이 사건 증여재산에 관하여 증여일인 2008. 4. 3.에 공동근저당권이 설정되었으므로 다른 특별한 사정이 없는 한 이 사건 증여재산이 담보하는 채권액, 즉 이 사건 제1부동산과 제2부동산이 담보하는 채권액 중 증여일 현재의 각 부동산 가액으로 안분하여 계산한 금액을 상증세법 시행령 제63조 제1항 제3호 소정의 ‘평가기준일 현재 당해 재산이 담보하는 채권액’으로 볼 수 있다"

**미증명** (rule_gap): 쟁점은 법 제66조 제1호, 시행령 제63조 제1항 제3호(저당권 등이 설정된 재산의 평가 특례: 담보하는 채권액과 법 제60조 평가액 중 큰 금액)의 적용인데, 이 특례는 규칙으로 옮겨져 있지 않다(Lawful은 시가 평가와 보충적 평가만 다룬다). 판결문에는 과세관청이 실제로 어떤 가액으로 평가했는지 말하는 사실 문장도 없다. 대법원은 증여일 당일 설정된 근저당권의 피담보채권액도 다른 특별한 사정이 없는 한 평가기준일 현재 담보하는 채권액으로 볼 수 있다고 하여 처분이 위법하다는 원심을 파기환송했다(처분이 적법하다고 확정한 것은 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s15] 원문: "증여일인 2008. 4. 3." -/
  f2 : w.cause = .gift
  /-- [s15] 원문: "증여일인 2008. 4. 3." -/
  f3 : w.baseDate = 20080403

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20080403 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2013Du1850
