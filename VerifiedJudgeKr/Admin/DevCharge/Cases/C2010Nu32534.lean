import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 서울고등법원 2011-05-24 선고 2010누32534 (학교용지부담금환급거부처분취소청구등)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-05-24_2010누32534.md` (sha256 `a8a2b1ee535e1742…`).
문장 대장: `docs/devcharge5/ledger/2010누32534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2010Nu32534

namespace I1

/-!
## 쟁점 2010누32534-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 없다(그 분양분을 빼야 하거나 면제해야 한다)
[s75] 원문: "피고 남양주시장은 원고에게 이 사건 부담금을 환급할 의무가 있다"

이 판결이 스스로 세운 법리로 증명함: free_supply_agreement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2006. 12. 21. 남양주시 진접읍 부평리 579 외 17필지" -/
  f1 : w.schoolApproval = some 20061221
  /-- [s18] 원문: "원고는 2009. 3. 31. 남양주교육청과의 사이에 부평초등학교의 시설규모를 종전의 24학급 규모에서 12학급 규모로 변경하는 내용의 ‘부평초등학교 설립 및 기부채납 협약서’(갑 제6호증의 19)을 다시 작성하였다" -/
  f2 : w.freeSupplyAgreed = some 20090331
  /-- [s20] 원문: "2010. 3. 23. 원고 명의로 소유권보존등기를 마침과 동시에 경기도 명의로 소유권이전등기를 마쳐줌으로써 기부채납협약을 이행하였다" -/
  f3 : w.freeSupplyDone = some 20100323
  /-- [s19] 원문: "피고 남양주시장은 2009. 9. 28." -/
  f4 : w.exemptionDecided = some 20090928

theorem holding (w : World) (hf : Findings w) : FreeSupplyExempt w := by
  exact ⟨20090331, 20090928, Or.inl hf.f2, hf.f4, by decide, by decide, 20100323, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolApproval := some 20061221
    freeSupplyAgreed := some 20090331
    freeSupplyDone := some 20100323
    exemptionDecided := some 20090928 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2010Nu32534
