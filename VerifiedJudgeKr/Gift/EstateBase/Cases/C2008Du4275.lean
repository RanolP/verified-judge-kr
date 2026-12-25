import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2011-07-14 선고 2008두4275 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2008두4275.md` (sha256 `ac9d312bb47a53dc…`).
원심: 부산고등법원 2008-02-01 선고 2006누5618, precedent-kr `세무/하급심/부산고등법원_2008-02-01_2006누5618.md` (sha256 `6e6bc47748f712ea…`).
문장 대장: `docs/inh13/ledger/2008두4275.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2008Du4275

namespace I1

/-!
## 쟁점 2008두4275-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s10] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): 원심에서 피상속인이 비거주자라는 사실(a12), 문제된 채무가 연대보증채무이고 가압류되었다는 사실(a35·a39)을 가져왔다. 그 채무가 국내 사업장 장부로 확인되는 채무가 아니라고 말하는 구절은 대법원·원심에 없다. 규칙 설명은 Bool 필드의 false를 '법원이 인정하지 않았다(증명이 없다고 본 경우 포함)'로 정하지만, 언급이 없는 것을 inBusinessBooks = false 전제로 적을지는 사람이 정할 일이어서 그 가정 아래의 ¬ Deductible w까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제1조 제1항 제2호, 제14조 제2항" -/
  f1 : w.lawBefore = some 6780
  /-- [s14] 원문: "원고들의 피상속인인 소외인이 2002. 9. 14. 사망함에 따라" -/
  f2 : w.death = some 20020914
  /-- [원심 부산고등법원 2008-02-01 선고 2006누5618 · a12] 원문: "원고들은 2002. 9. 14. 사망한 비거주자"
  상급심에서 파기·배척되지 않음: 당사자 사이에 다툼 없거나 인정된 사실(a11). 상고 제1점은 가압류채무의 공제 법리만 다투었고 배척됨(s10) -/
  f3 : w.resident = some false
  /-- [원심 부산고등법원 2008-02-01 선고 2006누5618 · a35] 원문: "동아상호기업의 대표이사로서 연대보증을 하였는데"
  상급심에서 파기·배척되지 않음: 원심 인정사실(a38). 파기 사유는 주식 평가(s17-s18)이고 채무의 성질은 다투어지지 않음 -/
  f4 : w.item = .guaranty
  /-- [원심 부산고등법원 2008-02-01 선고 2006누5618 · a39] 원문: "이 사건 주식에 대한 가압류결정을 받았다는 것이다"
  상급심이 수긍함: [s10] "같은 취지의 원심의 판단은 정당하고" -/
  f5 : w.security = some .attachment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.inBusinessBooks = false → ¬ Deductible w := by
  intro hb
  rintro (⟨hr, _⟩ | ⟨_, _, hx⟩)
  · rw [hf.f3] at hr
    cases hr
  · simp only [hf.f4] at hx
    rcases hx with ⟨s, hs, hok⟩ | h
    · rw [hf.f5] at hs
      cases hs
      exact hok
    · rw [hb] at h
      cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    death := some 20020914
    resident := some false
    item := .guaranty
    security := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2008Du4275
