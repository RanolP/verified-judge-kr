import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2005-05-13 선고 2004두1520 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-05-13_2004두1520.md` (sha256 `b7e2c9e22b3f3226…`).
문장 대장: `docs/pit98/ledger/2004두1520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2004Du1520

namespace I2

/-!
## 쟁점 2004두1520-2 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s13] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (vocab_gap): 원심이 인정하고 대법원이 수긍한 양도시기(잔금청산일)는 '1998. 6.경'으로 일자가 없어 YYYYMMDD 꼴의 paid에 옮길 수 없다(본문 Timing.payment를 쓸 수 없음). 계약일도 '1997. 3. 24.경'이라고만 적혀 있다. 또 처분이 어느 날을 중소기업 해당 여부의 판정 기준일(양도시기)로 전제했는지 말하는 구절이 없어 Unlawful w의 premise도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 15969
  /-- [s12] 원문: "이 사건 주식의 양도시기(잔금청산일)인 1998. 6.경" -/
  f3 : w.acquisition = false
  /-- [s12] 원문: "이 사건 주식을 양도하는 매매계약을 체결" -/
  f4 : w.kind = .sale
  /-- [s12] 원문: "이 사건 주식" -/
  f5 : w.realEstate = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 15969 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TransferDate.Cases.C2004Du1520
