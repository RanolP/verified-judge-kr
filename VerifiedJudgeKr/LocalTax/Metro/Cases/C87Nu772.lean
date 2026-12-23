import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1988-03-22 선고 87누772 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-03-22_87누772.md` (sha256 `7a02f51c7b94ca7f…`).
문장 대장: `docs/metro13/ledger/87누772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu772

namespace I1

/-!
## 쟁점 87누772-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "원고법인이 설립된 후 5년 이내에 그 앞으로 위 부동산에 관한 소유권이전등기를 마친 이상"

**미증명** (no_facts): 법원이 판단한 것은 범위 요건(설립 후 5년 이내의 일체의 부동산등기)이다. 규칙의 Scope(대통령령 제11751호 이후분)는 (1) 설립 후 5년 이내의 취득(Within5y, 취득일 기준)과 (2) 당해 법인과 관계되어 취득했다는 판단(related, 2003두7620의 법리)을 요구하는데, 판결문에는 취득일이 없고 등기일(1985. 11. 7.)만 있으며 '5년 이내에 소유권이전등기를 마친'이라고만 했다. 관계 여부를 말하는 판단 구절도 없다(법원은 용도를 불문한다고 했고, 채권 회수 방편이라는 사정은 '비록 … 이었다 하여'라는 가정 속에 있다). 부동산 소재지 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고법인이 설립된 후 5년 이내에 그 앞으로 위 부동산에 관한 소유권이전등기를 마친 이상" -/
  f1 : w.basis = .metroCorp
  /-- [s14] 원문: "등록세의 중과세대상에서 제외될 수 없는 것이다" -/
  f2 : w.tax = .registration
  /-- [s9] 원문: "원고는 1983.5.2 설립되어 대구 중구 덕산동 126에 본점을 설치한 후" -/
  f3 : w.eventKind = .establishment
  /-- [s9] 원문: "원고는 1983.5.2 설립되어 대구 중구 덕산동 126에 본점을 설치한 후" -/
  f4 : w.eventDate = some 19830502
  /-- [s9] 원문: "원고는 1983.5.2 설립되어 대구 중구 덕산동 126에 본점을 설치한 후" -/
  f5 : w.eventPlace = some .daegu
  /-- [s9] 원문: "1985.11.7 이 사건 부동산에 대하여 경락을 원인으로 소유권이전등기를 마쳤다" -/
  f6 : w.regDate = some 19851107
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none
  /-- [m3] 원문: "동법시행령(1985.8.26.대통령령 제11751호) 제102조 제2항" -/
  f8 : w.decreeAsOf = some 11751
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.lawBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TriggerMet w ∧ On w 11751 19850826 := by
  have ht : taxDate w = some 19851107 := by simp [taxDate, hf.f2, hf.f6]
  refine ⟨?_, by simp [decreeHas, hf.f7], Or.inl ⟨19851107, ht, by decide⟩⟩
  simp only [TriggerMet, hf.f3]
  refine ⟨.daegu, hf.f5, ?_⟩
  simp only [InMetro]
  refine ⟨fun hn => ?_, Or.inr ⟨19851107, ht, by decide⟩⟩
  have h2 := hn.2
  simp [hf.f2] at h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventDate := some 19830502
    eventPlace := some .daegu
    regDate := some 19851107
    decreeAsOf := some 11751 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu772
