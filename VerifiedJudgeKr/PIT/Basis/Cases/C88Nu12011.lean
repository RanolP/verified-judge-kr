import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-07-11 선고 88누12011 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-11_88누12011.md` (sha256 `7ffa19fb93038f95…`).
문장 대장: `docs/pit96/ledger/88누12011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu12011

namespace I1

/-!
## 쟁점 88누12011-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s15] 원문: "원심이 이 사건 주식양도대금을 실지거래가액이 아니라고 판단한 것은 위에서 본 법리를 오해한데서 나온 것으로 위법하고"

**미증명** (no_facts): 대법원은 경영권을 수반한 주식 양도대금도 실지양도가액이라고만 판단하고 원심을 파기환송했다. Lawful w를 세우려면 시기(양도일 또는 법령 개정 표기)와 실지거래가액 사유(구 시행령 제170조 제4항)가 필요한데, 판결문에 양도일도 법령 공포번호 표기도 없어 StdEra·EraB를 세울 수 없고, 취득가액에 관한 구절과 과세관청이 취득가액에 쓴 기준도 없다. 법인에게 양도했고 그 실지양도가액이 확인된다는 점(PublicConfirmed w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 주식(소외 부흥건설주식회사의 발행주식 2,000,000주 전부)" -/
  f1 : w.asset = .share
  /-- [s7] 원문: "원고가 소외 삼환기업주식회사에 대하여 한 이 사건 주식" -/
  f2 : w.transferredTo = .corporation
  /-- [s8] 원문: "그 양도대금 3,662,774,134원" -/
  f3 : w.transferPrice = some 3662774134
  /-- [s8] 원문: "위 양도대금을 실지거래가액으로 보고서 한 이 사건 부과처분" -/
  f4 : w.assessed ≠ .standard

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PublicConfirmed w := by
  exact Or.inr ⟨by simp [hf.f2], ⟨_, hf.f3⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    transferredTo := .corporation
    transferPrice := some 3662774134
    assessed := .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu12011
