import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2015-09-24 선고 2013두9618 (과세처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-24_2013두9618.md` (sha256 `5b8d552aa894a8ca…`).
문장 대장: `docs/pit96/ledger/2013두9618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2013Du9618

namespace I1

/-!
## 쟁점 2013두9618-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s14] 원문: "원고의 이 사건 부동산 취득일은 구 조특법 시행령 제79조의2 제1항 [별표 7] 제26호에 정한 기준시가 과세기준일에 해당하는 관광지 지정공고일인 1983. 11. 28.경 이후라고 보아야 함에도, 원심은 이와 달리"

**미증명** (rule_gap): 쟁점은 구 조세특례제한법 제85조(투기지정지역 안의 공익사업용 부동산을 기준시가 과세기준일 전에 취득해 사업시행자에게 양도하면 기준시가에 의할 수 있다)의 기준시가 과세기준일이 관광지 지정일인지 조성계획 승인일인지다. 규칙에는 조세특례제한법 특례가 없다(rules_notes '규칙에 없는 것'). 소득세법 규칙만으로는 지정지역 부동산이어서 실지거래가액 사유(DealKind)가 있다는 점까지 증명되지만, 그 증명은 취득일이 기준일 전이어도(법원이 위법하다고 볼 경우에도) 똑같이 성립하므로 법원의 결론을 끌어낸 것이 아니다. 그래서 Lawful w는 증명하지 않고 부분 증명으로만 두었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2006. 12. 29. 이 사건 관광지의 제3지구 조성사업에 관한 공공용지 협의취득 과정에서 그 사업을 시행하는 보령시에 이 사건 부동산을 양도한 사실" -/
  f1 : w.transferDate = some 20061229
  /-- [s9] 원문: "그 사업을 시행하는 보령시에 이 사건 부동산을 양도한 사실" -/
  f2 : w.transferredTo = .localGov
  /-- [s9] 원문: "이 사건 부동산이 있는 보령시는 2005. 8. 19. 구 소득세법(2008. 2. 29. 법률 제8852호로 개정되기 전의 것) 제104조의2 제1항에 의한 투기지정지역으로 지정된 사실" -/
  f3 : w.inDesignatedArea = true
  /-- [s10] 원문: "그 양도가액 및 취득가액을 실지거래가액으로 산정한 이 사건 처분" -/
  f4 : w.assessed = .actual
  /-- [s9] 원문: "보령시 (주소 1 생략) 대 198㎡, 1995. 2. 27. (주소 2 생략) 답 1,689㎡, 2001. 1. 30. (주소 3 생략) 대 360㎡(이하 이들 토지를 ‘이 사건 부동산’이라 한다)" -/
  f5 : w.asset = .realty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ DealKind w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f5⟩
  exact ⟨hS, .designatedArea ⟨hS, by simp [LawHas, Has, hf.f1]⟩ (by simp [LawHas, Has, hf.f1]) hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20061229
    transferredTo := .localGov
    inDesignatedArea := true
    assessed := .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2013Du9618
