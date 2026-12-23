import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1983-07-12 선고 82누134 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-12_82누134.md` (sha256 `5bf24244da6c1897…`).
문장 대장: `docs/pit96/ledger/82누134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C82Nu134

namespace I1

/-!
## 쟁점 82누134-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s10] 원문: "양도소득산정에 있어 실지취득가액에 관한 법리를 오해하여 기준시가를 실지취득가액으로 인정한 위법을 저질러 판결에 영향을 미쳤다 할 것이므로 이 점을 지적한 논지는 이유 있다"

**미증명** (rule_gap): 법원은 1967. 12. 31. 이전에 취득한 자산의 1968. 1. 1. 현재 시가를 알 수 없어 기준시가(또는 시행령 부칙 제9조 단서의 합산 가액)로 취득가액이 정해지는 경우에는 양도가액도 기준시가에 의해야 한다고 하여, 기준시가를 실지취득가액으로 의제해 실지거래가액으로 계산한 원심을 파기했다. 의제취득일의 취득가액에 관한 이 법리는 규칙에 없다(rules_notes '규칙에 없는 것'). 판결문에는 실지취득가액을 확인할 수 없다고 인정한 구절도, 양도일·신고 여부 구절도 없고, 적용 법령의 개정 표기(법률 제3175호·대통령령 제9698호로 개정되기 전의 것)는 법령 문장(s8)에만 있어 인정사실의 출처로 쓰지 못했다. 사건은 환송되어 1968. 1. 1. 현재 시가를 알 수 있는지는 다시 심리된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 토지 (주소 2 생략) 임야 15,006평" -/
  f1 : w.asset = .realty
  /-- [s7] 원문: "이 사건 처분은 실지취득가액을 금 15,006원이 아닌 금 5,369원으로 인정한 점" -/
  f2 : w.assessed ≠ .standard

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C82Nu134
