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

이 판결이 스스로 세운 법리로 증명함: tourism_base_day
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 2006. 12. 29. 이 사건 관광지의 제3지구 조성사업에 관한 공공용지 협의취득 과정에서 그 사업을 시행하는 보령시에 이 사건 부동산을 양도한 사실" -/
  f1 : w.transferDate = some 20061229
  /-- [s9] 원문: "보령시 (주소 1 생략) 대 198㎡, 1995. 2. 27. (주소 2 생략) 답 1,689㎡, 2001. 1. 30. (주소 3 생략) 대 360㎡" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "이 사건 부동산이 있는 보령시는 2005. 8. 19. 구 소득세법(2008. 2. 29. 법률 제8852호로 개정되기 전의 것) 제104조의2 제1항에 의한 투기지정지역으로 지정된 사실" -/
  f3 : w.inDesignatedArea = true
  /-- [s9] 원문: "이 사건 부동산이 있는 보령시는 2005. 8. 19. 구 소득세법(2008. 2. 29. 법률 제8852호로 개정되기 전의 것) 제104조의2 제1항에 의한 투기지정지역으로 지정된 사실" -/
  f4 : w.areaDesignated = some 20050819
  /-- [s10] 원문: "그 양도가액 및 취득가액을 실지거래가액으로 산정한 이 사건 처분" -/
  f5 : w.assessed = .actual
  /-- [s9] 원문: "원고는 1991. 7. 5. 보령시 (주소 1 생략) 대 198㎡, 1995. 2. 27. (주소 2 생략) 답 1,689㎡, 2001. 1. 30. (주소 3 생략) 대 360㎡(이하 이들 토지를 ‘이 사건 부동산’이라 한다)를 각 취득하였고" -/
  f6 : ∃ d, w.acqDate = some d ∧ 19910705 ≤ d
  /-- [s9] 원문: "이 사건 관광지의 제3지구 조성사업" -/
  f7 : w.project = some .tourism
  /-- [s14] 원문: "관광지 지정공고일인 1983. 11. 28.경" -/
  f8 : ∃ d, w.zoneNotice = some d ∧ d ≤ 19831231
  /-- [s10] 원문: "공익사업법 제20조 제1항에 의한 사업인정고시일로 간주되는 위 2005. 8. 10." -/
  f9 : w.bizApproval = some 20050810
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.decreeAsOf = none

theorem holding (w : World) (hf : Findings w) : Lawful w ∧ ¬ Special85 w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hK : DealKind w := .designatedArea ⟨hS, by simp [LawHas, Has, hf.f1]⟩ (by simp [LawHas, Has, hf.f1]) hf.f3
  have hB : ¬ EraB w := fun h => by have := h.2; simp [Dec1996Off, Lacks, hf.f10, hf.f11, hf.f12] at this
  constructor
  · simp only [Lawful, hf.f5]
    exact Or.inr (Or.inr ⟨hS, Or.inr ⟨⟨hK, fun h => absurd h hB⟩, fun h => hB h.1⟩⟩)
  · intro ⟨_, _, ⟨a, b, ha1, hb, hlt⟩, _⟩
    obtain ⟨c, hc, hc1⟩ := hf.f6
    obtain ⟨n, hn, hn1⟩ := hf.f8
    have e1 : ¬ (20050819 < n) := by omega
    have e2 : ¬ (20050810 - 20000 < n) := by omega
    have : BaseDay w = some n := by
      simp only [BaseDay, hf.f7, hn, hf.f4, hf.f9, Option.any, e1, e2, decide_false, Bool.false_eq_true, if_false]
    rw [this] at hb; rw [hc] at ha1
    have e3 := Option.some.inj hb
    have e4 := Option.some.inj ha1
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20061229
    inDesignatedArea := true
    areaDesignated := some 20050819
    assessed := .actual
    acqDate := some 19910705
    project := some .tourism
    zoneNotice := some 19831128
    bizApproval := some 20050810 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ⟨19910705, by simp [model, World.base], by decide⟩, ?_, ⟨19831128, by simp [model, World.base], by decide⟩, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2013Du9618
