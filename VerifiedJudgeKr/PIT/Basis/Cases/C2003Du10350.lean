import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2004-09-24 선고 2003두10350 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2003두10350.md` (sha256 `25d7ae6dc4668f8a…`).
문장 대장: `docs/pit96/ledger/2003두10350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2003Du10350

namespace I1

/-!
## 쟁점 2003두10350-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s19] 원문: "이러한 원심의 판단은 옳은 것으로 수긍이 가고"

**미증명** (rule_gap): 쟁점은 의제취득일 전에 취득한 자산의 양도가액을 실지거래가액으로 할 때 취득가액을 의제취득일 현재의 환산가액으로 해야 하는지(법 제100조 제1항, 시행령 제176조의2)다. 규칙에는 환산가액 계산과 의제취득일이 없다(rules_notes '규칙에 없는 것'). 과세관청의 처분(양도가액은 신고한 실지거래가액, 취득가액은 의제취득일 현재 환산가액)은 Basis의 actual·mixed 어느 쪽인지가 법 제100조 제1항의 해석에 달려 있어 w.assessed로 옮기지 않았다. 또 양도가액만 실지거래가액으로 한 예정신고는 Filing 어휘로 옮길 수 없고, 확정신고의 내용과 증빙서류 제출을 말하는 구절도 없다. 2000년 이후 시기(EraD)라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부동산을 2000. 3. 6.에 양도한 뒤" -/
  f1 : w.transferDate = some 20000306
  /-- [s15] 원문: "이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [m2] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것)" -/
  f3 : w.lawBefore = some 6292
  /-- [m6] 원문: "구 소득세법시행령(2000. 12. 29. 대통령령 제17032호로 개정되기 전의 것)" -/
  f4 : w.decreeBefore = some 17032

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraD w := by
  exact ⟨⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩, by simp [LawHas, Has, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20000306
    lawBefore := some 6292
    decreeBefore := some 17032 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2003Du10350
