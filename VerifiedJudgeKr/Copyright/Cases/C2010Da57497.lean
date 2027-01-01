import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-01-12 선고 2010다57497 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2012-01-12_2010다57497.md` (sha256 `76de6895832f72ad…`).
원심: 서울고등법원 2010-06-24 선고 2009나82215, precedent-kr `민사/하급심/서울고등법원_2010-06-24_2009나82215.md` (sha256 `a916dc36ea4f076e…`).
문장 대장: `docs/copyright/ledger/2010다57497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da57497

namespace I1

/-!
## 쟁점 2010다57497-1 — 보정용

법원의 결론: 공중에 대한 전송임
[s11] 원문: "원고의 공중송신권 또는 전송권을 침해한다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 서비스를 이미 구입한 이용자들은 계속 이용할 수 있었던 사실" -/
  f1 : w.continuedServiceToBuyers
  /-- [s10] 원문: "이용자들이 MP3 파일 등을 다운로드받을 때에는 위 음악 사이트에서 음원 DB에 저장된 음원 파일 등을 보내주는 방식이 사용되고 있는 사실" -/
  f2 : w.serverSendsStoredFile
  /-- [s11] 원문: "다수의 자가 위 음악 사이트에서 이 사건 각 음악저작물에 관한 MP3 파일 등을 공통적으로 사용하고 있어" -/
  f3 : w.buyersAreMany
  /-- [s11] 원문: "저작권법 제2조 제32호에 규정된 ‘공중’" -/
  f4 : w.publicDefinitionApplies
  /-- [원심 서울고등법원 2010-06-24 선고 2009나82215 · a23] 원문: "2004. 4. 6. 저작권 협회에게 이에 관한 계약해지를 통지하였다"
  상급심이 수긍함: [s29] "원고가 사단법인 한국음악저작권협회와 이 사건 각 음악저작물에 관한 신탁계약을 해지하였다고 하더라도" -/
  f5 : w.trustTerminated
  /-- [원심 서울고등법원 2010-06-24 선고 2009나82215 · a25] 원문: "저작권자 및 실연권자인 원고로부터 이 사건 각 음악저작물에 대한 이용허락을 받지 아니한 상태에서"
  상급심에서 파기·배척되지 않음: 상고이유는 이용자가 공중인지, 성명 표시, 손해액 등이고 이 사실은 다투어지지 않았다. 대법원도 파기하지 않았다. -/
  f6 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2010-06-24 선고 2009나82215 · a19] 원문: "대중가요인 다음 각 음악저작물"
  상급심에서 파기·배척되지 않음: 상고이유는 이용자가 공중인지, 성명 표시, 손해액 등이고 이 사실은 다투어지지 않았다. 대법원도 파기하지 않았다. -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .interactiveTransmission := by
  exact ⟨.undisputed ha.a1, .reverted hf.f5, .sentToBuyers (.toBuyers hf.f1 hf.f2 hf.f3 hf.f4), .noLicense hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    continuedServiceToBuyers := True
    serverSendsStoredFile := True
    buyersAreMany := True
    publicDefinitionApplies := True
    trustTerminated := True
    holderLicense := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다57497-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s13] 원문: "원고의 복제권을 침해한다고 할 수 없으니"

**미증명** (rule_gap): 서버 파일의 다운로드 서비스 제공이 사업자의 복제인지다. "유형물에 고정하는 것 등에 해당한다고 볼 수 없"다는 판단이 곧 결론이고, 송신하는 자는 복제 주체가 아니라는 일반 법리가 판결문에 없다.
-/

end I2

namespace I3

/-!
## 쟁점 2010다57497-3 — 보정용

법원의 결론: 성명표시권 침해
[s17] 원문: "원고의 성명표시권을 침해한 것으로 보아야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: misnamed_in_lyrics_view
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "가사보기 서비스만을 제공하는 것이 아니라 MP3 파일 다운로드, 미리듣기 등의 서비스를 제공하고 있고" -/
  f1 : w.providesSoundServices
  /-- [s16] 원문: "위 저작물에 관한 가사보기 서비스에서만 작곡자의 성명을 ‘소외인’으로 잘못 표시" -/
  f2 : w.misnamedInLyricsView
  /-- [s16] 원문: "다른 음원제공 서비스에서는 ‘하늘색 꿈’의 작곡자인 원고의 성명을 전혀 표시하지 않고" -/
  f3 : w.authorShownElsewhere = some false

theorem holding (w : World) (hf : Findings w) : w.attributionExcused ≠ some true → AttributionBreach w := by
  exact fun h => .misnamedInLyrics hf.f1 hf.f2 hf.f3 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providesSoundServices := True
    misnamedInLyricsView := True
    authorShownElsewhere := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I5

/-!
## 쟁점 2010다57497-5 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s25] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: link_target_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "인터넷 이용자들이 개인 블로그 등에 걸어 놓은 링크의 대상 사이트의 운영자" -/
  f1 : w.onlyTargetOfUserLinks

theorem holding (w : World) (hf : Findings w) : NotInfringes w .link := by
  exact .noUse (.linkTarget hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyTargetOfUserLinks := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2010다57497-6 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s27] 원문: "원심의 위와 같은 판단도 수긍할 수 있고"

**미증명** (no_facts): 동일성을 해할 정도의 변경인지가 다툼이다. "변경되었다고 볼 증거가 부족"하다는 판단뿐이고, 반주곡이 어떻게 달라졌거나 같은지의 사실이 없다. 빠진 사실: 반주곡과 원곡이 선율·화성·리듬에서 같거나 다른 점.
-/

end I6

end VJK.Copyright.Ledger.Cases.C2010Da57497
