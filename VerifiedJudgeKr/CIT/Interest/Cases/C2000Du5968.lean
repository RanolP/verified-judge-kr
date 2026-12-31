import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2002-12-10 선고 2000두5968 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-10_2000두5968.md` (sha256 `9836bf82cb1b9d30…`).
원심: 서울고등법원 2000-06-22 선고 97구26908, precedent-kr `세무/하급심/서울고등법원_2000-06-22_97구26908.md` (sha256 `f48eb32a9dccf94e…`).
문장 대장: `docs/cit28/ledger/2000두5968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2000Du5968

namespace I1

/-!
## 쟁점 2000두5968-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "원심의 판단 잘못은 판결 결과에 아무런 영향이 없다"

이 판결이 스스로 세운 법리로 증명함: separate_books
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "회원제 골프장업 사업계획승인을 얻어" -/
  f1 : w.ground = .golf
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제18조의3 제1항" -/
  f2 : w.lawBefore = some 5581
  /-- [원심 서울고등법원 2000-06-22 선고 97구26908 · a19] 원문: "위 각 사업연도에 있어서 원고의 화학섬유제조업에서의 수입금액이 골프장업에서의 수입금액보다 많았다."
  상급심에서 파기·배척되지 않음: 상고이유는 부칙 제6조의 주업 간주(구분경리)와 의무보유 면적만 다투었다. 제1심이자 원심이 처분 경위에서 증거로 인정한 두 사업의 수입금액 비교는 다투어지지 않았고 대법원은 상고를 기각했다. -/
  f3 : w.bizRevenueSmaller = some true
  /-- [s14] 원문: "지급어음 등의 계정은 다른 사업과 구별함이 없이 본사에서 일괄적으로 처리하였으며, 차입금의 경우에도 사업별로 그 용도에 따라 구분하지 아니한 사실" -/
  f4 : w.golfDebtsSeparate = some false
  /-- [s19] 원문: "최소한 보유하여야 하는 부지면적에 대한 제한이 없고" -/
  f5 : w.noMinimumAreaRule = true

theorem holding (w : World) (hf : Findings w) : GolfBody w ∧ ¬ MandatoryArea w := by
  refine ⟨⟨hf.f1, Or.inr ⟨5581, hf.f2, by decide⟩, ?_⟩, ?_⟩
  · rintro ⟨h | h, _⟩
    · rw [hf.f3] at h
      cases h
    · have h2 := h.2.1
      rw [hf.f4] at h2
      cases h2
  · intro h
    have h1 := h.1
    rw [hf.f5] at h1
    cases h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .golf
    lawBefore := some 5581
    bizRevenueSmaller := some true
    golfDebtsSeparate := some false
    noMinimumAreaRule := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2000Du5968
