import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-03-12 선고 84누688 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-03-12_84누688.md` (sha256 `b1b9b5958210d73c…`).
문장 대장: `docs/nts39/ledger/84누688.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu688

namespace I1

/-!
## 쟁점 84누688-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s7] 원문: "위 회사의 발행주식 총액의 100분지 51 이상에 해당하는 주식을 가진 과점주주로 인정하고"

**미증명** (no_facts): 조문 버전을 정할 구절이 없다. 판결문에 '법률 제n호로 개정되기 전' 표기가 없고, 원고에게 제2차 납세의무의 납부고지를 한 날을 말하는 구절도 없어 Pre1993(납부고지일이 1993. 12. 31. 전)이 증명되지 않는다. 그래서 Obligor39의 어느 생성자도 쓸 수 없고, 아우의 보유를 합산할 구 시행령 적용(OldRel)도 증명되지 않는다(본인과 처만으로는 49.25%). 선고일은 전제로 쓰지 않는다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s7] 원문: "소외 흥진공업주식회사가 체납한 1982년 1기분 부가가치세의 납세의무 성립일인 1982.6.30. 현재" -/
  f2 : w.accrualDate = 19820630
  /-- [s7] 원문: "위 회사의 발행주식 200,000주중 원고가 92,500주" -/
  f3 : w.role = .shareholder
  /-- [s7] 원문: "위 회사의 발행주식 200,000주중 원고가 92,500주, 그의 처인 소외 1이 6,000주, 그의 아우인 소외 2가 6,000주를 각 소유하여" -/
  f4 : [({ rel := .self, bp := 4625 } : Holder), { rel := .spouse, bp := 300 }, { rel := .blood 2, bp := 300 }].Sublist w.holders

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Pre1993 w → ¬ w.extraordinary → Obligor39 w := by
  intro hp hx
  refine .pre1993 hp ⟨Or.inl hf.f3, [({ rel := .self, bp := 4625 } : Holder), { rel := .spouse, bp := 300 }, { rel := .blood 2, bp := 300 }], hf.f4, ⟨{ rel := .self, bp := 4625 }, by simp, rfl⟩, ?_, Or.inl ⟨by simp [Thr51, hf.f1, hf.f2], by simp [bpSum]⟩⟩ hx
  intro h hh
  simp at hh
  rcases hh with rfl | rfl | rfl
  · exact ⟨Or.inl rfl, Or.inl trivial⟩
  · exact ⟨Or.inl rfl, Or.inl trivial⟩
  · exact ⟨Or.inl rfl, Or.inl (Or.inl ⟨Or.inl hp, by decide⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accrualDate := 19820630
    role := .shareholder
    holders := [({ rel := .self, bp := 4625 } : Holder), { rel := .spouse, bp := 300 }, { rel := .blood 2, bp := 300 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu688
