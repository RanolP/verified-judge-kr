import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2003-09-02 선고 2001두10677 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-02_2001두10677.md` (sha256 `129073a5c1bbe4c6…`).
문장 대장: `docs/inh60/ledger/2001두10677.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2001Du10677

namespace I1

/-!
## 쟁점 2001두10677-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "이와 달리 판단한 원심판결에는 이 사건 조항의 효력에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 시행령 제50조 제6항(평가기준일 현재 고시되어 있는 개별공시지가를 적용)이 모법의 위임이 없다거나 시가주의 원칙에 위배되어 무효라고 할 수 없다는 것만 판단하고, 다시 심리·판단하게 하려고 파기환송했다(s11). 이 사건 토지의 평가가 적법한지에 대한 결론은 내지 않았다. 판결문에는 시가를 산정하기 어려운 경우인지, 평가기준일이 언제인지, 개별공시지가를 어떻게 적용했는지 말하는 구절도 없어 HardToAssess w와 w.suppApplied 어느 쪽도 전제가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "이 사건 과세처분의 근거법령이 된 구 상속세및증여세법시행령(1999. 12. 31. 대통령령 제16660호로 개정되기 전의 것, 이하 '시행령'이라 한다) 제50조 제6항" -/
  f2 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2001Du10677
