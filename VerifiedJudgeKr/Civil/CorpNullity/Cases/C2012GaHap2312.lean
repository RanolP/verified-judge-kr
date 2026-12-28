import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 울산지방법원 2013-02-06 선고 2012가합2312 (신주발행무효)

원문: precedent-kr `민사/하급심/울산지방법원_2013-02-06_2012가합2312.md` (sha256 `b9e1a7680760d260…`).
문장 대장: `docs/corpnull429/ledger/2012가합2312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2012GaHap2312

namespace I1

/-!
## 쟁점 2012가합2312-1 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해했다
[s58] 원문: "이 사건 신주발행은 기존 주주의 신주인수권을 부당하게 침해하는 방법으로 행해진 것"

**미증명** (no_facts): 순환: 침해라는 결론에는 경영상 목적에 필요하지 않다(¬ businessNeed)는 평가가 필요한데, 그것이 다툰 점이고 그에 대한 법원의 결론이다. 2001. 7. 24. 뒤의 제3자배정이라는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "2012. 4. 6. 주금을 납입한 후 피고 회사의 신주 7,974,482주를 인수(이하 ‘이 사건 신주발행’이라 한다)" -/
  f1 : w.act = some .shares
  /-- [s24] 원문: "2012. 4. 6. 주금을 납입한 후 피고 회사의 신주 7,974,482주를 인수(이하 ‘이 사건 신주발행’이라 한다)" -/
  f2 : w.actOn = some 20120406
  /-- [s18] 원문: "제3자 배정" -/
  f3 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ThirdParty w ∧ ∃ a, w.actOn = some a ∧ 20010724 ≤ a := by
  exact ⟨hf.f3, _, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20120406
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012가합2312-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s58] 원문: "무효이다"

**미증명** (no_facts): 순환: 무효에는 신주인수권 침해 등의 위반과 그 흠이 묵과할 수 없는 정도라는 평가(gross)가 필요한데, 둘 다 다툰 점에 대한 법원의 결론이다. 신주발행이고 제3자배정이라는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "2012. 4. 6. 주금을 납입한 후 피고 회사의 신주 7,974,482주를 인수(이하 ‘이 사건 신주발행’이라 한다)" -/
  f1 : w.act = some .shares
  /-- [s24] 원문: "2012. 4. 6. 주금을 납입한 후 피고 회사의 신주 7,974,482주를 인수(이하 ‘이 사건 신주발행’이라 한다)" -/
  f2 : w.actOn = some 20120406
  /-- [s18] 원문: "제3자 배정" -/
  f3 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ ThirdParty w := by
  exact ⟨Or.inl hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20120406
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2012GaHap2312
