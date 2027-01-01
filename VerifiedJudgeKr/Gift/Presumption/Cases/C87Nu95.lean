import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1987-07-07 선고 87누95 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-07_87누95.md` (sha256 `90d5ddbc17da0ab1…`).
문장 대장: `docs/gift44/ledger/87누95.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C87Nu95

namespace I1

/-!
## 쟁점 87누95-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: double_registration, trust_return, void_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "상속세법 제34조 제1항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s10] 원문: "전업사를 경영하던 원고의 남편인 위 강대석" -/
  f2 : w.transferee = .spouse
  /-- [s10] 원문: "1984.9.28 의정부시의 승인을 받은 다음 말소되지 아니한 채 남아 있는 위 강대석명의의 제2등기에 터잡아 같은해 10.2, 같은해 9.29자 매매를 원인으로 하여 원고명의의 소유권이전등기를 경료하자" -/
  f3 : w.transferDate = 19841002
  /-- [s10] 원문: "위 강대석명의의 제2등기에 터잡아 같은해 10.2, 같은해 9.29자 매매를 원인으로 하여 원고명의의 소유권이전등기를 경료하자" -/
  f4 : w.conveyed = true
  /-- [s10] 원문: "1975.12.29 의정부시 명의의 소유권보존등기(이하 제1등기라고 한다)를 마친 사실" -/
  f5 : w.builderRegOn = some 19751229
  /-- [s10] 원문: "1977.10.7 위 강대석명의의 소유권보존등기(이하 제2등기라고 한다)가 마쳐진 사실" -/
  f6 : w.transferorRegOn = some 19771007
  /-- [s10] 원문: "말소되지 아니한 채 남아 있는 위 강대석명의의 제2등기에 터잡아" -/
  f7 : w.onTransferorReg = some true
  /-- [s13] 원문: "그 분양대금을 납부하여 오다가" -/
  f8 : w.transfereeFunded = some true
  /-- [s13] 원문: "원고가 애초부터 이 사건 건물을 그 남편인 강대석 명의로 분양을 받고" -/
  f9 : w.trustedToTransferor = some true
  /-- [s13] 원문: "그 분양자명의를 다시 원고앞으로 환원한 것" -/
  f10 : w.trustEnded = some true

theorem holding (w : World) (hf : Findings w) : ¬ Taxable44 w ∧ Void w ∧ TrustReturned w := by
  have v : Void w := Or.inr (Or.inl ⟨_, _, hf.f5, hf.f6, by decide, hf.f7⟩)
  exact ⟨not_taxable44_of_noTransfer w (noTransfer_of_void w v), v, hf.f1, Or.inr ⟨hf.f8, hf.f9, hf.f10⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    transferee := .spouse
    transferDate := 19841002
    conveyed := true
    builderRegOn := some 19751229
    transferorRegOn := some 19771007
    onTransferorReg := some true
    transfereeFunded := some true
    trustedToTransferor := some true
    trustEnded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C87Nu95
