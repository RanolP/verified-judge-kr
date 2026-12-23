import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-09-06 선고 2006두18522 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-09-06_2006두18522.md` (sha256 `31fa16f21daf0aaa…`).
원심: 서울고등법원 2006-11-07 선고 2004누22574, precedent-kr `세무/하급심/서울고등법원_2006-11-07_2004누22574.md` (sha256 `50766190ede04b5d…`).
제1심: 서울행정법원 2004-09-23 선고 2003구합34288, precedent-kr `세무/하급심/서울행정법원_2004-09-23_2003구합34288.md` (sha256 `609340ae37d56262…`).
문장 대장: `docs/cit52/ledger/2006두18522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du18522

namespace I1

/-!
## 쟁점 2006두18522-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "위와 같은 원심 판단은 정당한 것으로 수긍이 가고, 거기에 법인세법상 부당행위계산 부인 및 인정이자 산정에 관한 법리오해 등의 위법이 없다"

**미증명** (no_facts): 하급심 판결문으로 채권 보유(f4)와 특수관계·경제적 합리성 결여 판단(a1, a2)은 채웠으나 유형 요건 가운데 시가(Below)가 남는다. 제9호(제6호에 준함)의 시가는 이자율로 정하는데, 약정 이자가 없었다는 구절, 당좌대월이자율과 더 높은 차입이자율 유무를 말하는 구절이 원심·제1심에도 없다. 제1심이 적은 12%~20%는 '피고의 인정이자 산정방식'에 쓰인 기간별 '인정이자율'이고 당좌대월이자율이라고 하지 않았으며 기간마다 달라 하나의 값으로 옮길 수 없다. 평균회수기간(64일~111일)과 실제 회수기간(58일~914일)은 World에 대응하는 어휘가 없다. 특수관계는 사실에서 끌어내지 못했다: 원고 57.5% 출자는 동업계약상 약정으로만 적혀 있고, 이 영 버전에서는 납세의무자 자신의 출자(byBase)만으로 TieQualifies가 성립하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2002. 12. 30. 대통령령 제17826호로 개정되기 전의 것) 제53조 제1항, 제88조 제1항 제6호, 제89조" -/
  f1 : w.decreeBefore = some 17826
  /-- [s9] 원문: "다른 거래처에 대한 평균회수기간을 초과하여 이를 회수하지 않았으므로" -/
  f2 : w.form = .nonCollection
  /-- [s9] 원문: "원고는 자신이 주주인 주식회사 디지틀조선애드" -/
  f3 : ∃ h, Tie.shareholder h ∈ w.tiesFromCounterparty
  /-- [제1심 서울행정법원 2004-09-23 선고 2003구합34288 · b74] 원문: "원고에게 지급하지 않고 있는 매체사용료 채무는 1997. 9. 30. 현재 2,707,818,300원, 1998. 9. 30. 현재 8,376,927,864원, 1999. 9. 30. 현재 13,034,506,367원, 2000. 9. 30. 현재 17,662,668,753원이었다"
  상급심이 수긍함: [s9] "위와 같은 원심 판단은 정당한 것으로 수긍이 가고" -/
  f4 : w.claimHeld = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [제1심 서울행정법원 2004-09-23 선고 2003구합34288 · b95] 원문: "디지틀조선애드와 특수관계에 있었기 때문에 가능한 것이었다고 보이는데"
  상급심이 수긍함: [s9] "위와 같은 원심 판단은 정당한 것으로 수긍이 가고" -/
  a1 : Related w
  /-- [제1심 서울행정법원 2004-09-23 선고 2003구합34288 · b95] 원문: "매체사용료 채권의 회수를 지연하였다고 주장하는 것은 경제적으로 합리적인 것이라고는 할 수 없으므로"
  상급심이 수긍함: [s9] "위와 같은 원심 판단은 정당한 것으로 수긍이 가고" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ w.claimHeld = true ∧ ¬ w.rational := by
  exact ⟨ha.a1, hf.f4, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17826
    form := .nonCollection
    tiesFromCounterparty := [.shareholder {}]
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨{}, by simp [model, World.base]⟩, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2006Du18522
