import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2007-12-13 선고 2005도7517 (폭력행위등처벌에관한법률위반(야간집단·흉기등감금)·폭력행위등처벌에관한법률위반(집단·흉기등주거침입)·업무방해·폭력행위등처벌에관한법률위반(집단·흉기등상해)·폭력행위등처벌에관한법률위반(집단·흉기등손괴)·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2007-12-13_2005도7517.md` (sha256 `7a636c369111a750…`).
문장 대장: `docs/cba32/ledger/2005도7517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2005Do7517

namespace I1

/-!
## 쟁점 2005도7517-1 — 검증용(사후 검증)

법원의 결론: 중재 회부 뒤의 쟁의행위 금지기간에 어긋난다
[s12] 원문: "피고인에 대하여 이 사건 처벌조항에 의한 죄책을 묻는 것은 정당하다고 할 것이다"

**미증명** (no_facts): 중재회부일(2004. 7. 18.)은 있으나 쟁의행위를 시작하거나 계속한 날이 판결문에 없어 15일 안의 쟁의행위임을 보일 수 없다. 다툰 점인 특별조정위원회 구성의 흠(배제 신청한 공익위원의 지명)이 중재회부의 효력에 미치는지도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2004. 6. 28. 중앙노동위원회(이하 ‘중노위’라 한다)에 노동쟁의조정신청을 하자" -/
  f1 : w.mediationOn = some 20040628
  /-- [s11] 원문: "중노위 위원장은 같은 달 18.에 이 사건 직권중재회부결정을 한 점" -/
  f2 : w.arbitrationOn = some 20040718

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mediationOn := some 20040628
    arbitrationOn := some 20040718 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2005Do7517
