import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2013-05-09 선고 2012두27091 (법인세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-09_2012두27091.md` (sha256 `f5fb8169071a8d1c…`).
원심: 서울고등법원 2012-11-16 선고 2012누12121, precedent-kr `세무/하급심/서울고등법원_2012-11-16_2012누12121.md` (sha256 `dfcae7fce896dc52…`).
문장 대장: `docs/cit52/ledger/2012두27091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2012Du27091

namespace I1

/-!
## 쟁점 2012두27091-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s42] 원문: "원고에게 주식소각의 목적이 있었는지 여부를 판단하였어야 함에도 이러한 심리·판단을 하지 아니한 채"

**미증명** (court_undetermined): 대법원은 주식대금 지급이 업무무관 가지급금(무상 대여)인지의 전제가 되는 주식소각 목적 유무를 원심이 심리하지 않았다는 이유로 파기환송했을 뿐, 부당행위계산 부인 여부의 결론을 내지 않았다. 금전 대여로 볼지(form) 자체가 환송 후 판단 대상이라 거래 형태도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 10423
  /-- [m4] 원문: "구 법인세법 시행령(2010. 12. 30. 대통령령 제22577호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 22577
  /-- [s30] 원문: "약 3억 3,300만 원을 출자하여 얻은 자신의 지분 35.86%" -/
  f3 : Tie.shareholder { permille := some 358 } ∈ w.tiesFromTaxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w := by
  exact Or.inl ⟨_, hf.f3, Or.inr (Or.inr (by simp))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22577
    tiesFromTaxpayer := [.shareholder { permille := some 358 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2012Du27091
