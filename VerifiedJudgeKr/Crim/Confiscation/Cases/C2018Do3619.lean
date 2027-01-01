import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2018-05-30 선고 2018도3619 (아동·청소년의성보호에관한법률위반(음란물제작·배포등)·국민체육진흥법위반·전자금융거래법위반·정보통신망이용촉진및정보보호등에관한법률위반(음란물유포)·도박개장방조)

원문: precedent-kr `형사/대법원/대법원_2018-05-30_2018도3619.md` (sha256 `9fcbf2677a4b95b2…`).
문장 대장: `docs/confisc48/ledger/2018도3619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2018Do3619

namespace I1

/-!
## 쟁점 2018도3619-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s21] 원문: "비트코인을 몰수할 수 있다고 본 원심의 판단은 앞서 본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: intangible, token_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "범죄수익은닉규제법에 정한 중대범죄인" -/
  f1 : w.basis = .poca
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.crimeDate = none
  /-- [s18] 원문: "이른바 ‘가상화폐’의 일종이다" -/
  f3 : w.asset = some .virtual
  /-- [s15] 원문: "피고인의 정보통신망법 위반(음란물유포)죄와 도박개장방조죄" -/
  f4 : w.crimeFact = some .convicted
  /-- [s19] 원문: "비트코인을 대가로 지급받아" -/
  f6 : w.link = some .acquired
  /-- [s16] 원문: "정보통신망법 위반(음란물유포)죄와 도박개장방조죄에 의하여 취득한 비트코인" -/
  f7 : w.sourceCrime = some .other
  /-- [s19] 원문: "광고주들로부터 비트코인을 대가로 지급받아" -/
  f8 : w.owner = some .defendant
  /-- [s26] 원문: "피고인으로부터 임의제출받아 압수한" -/
  f9 : w.state = some .present
  /-- [s18] 원문: "비트코인은 경제적인 가치를 디지털로 표상하여 전자적으로 이전, 저장 및 거래가 가능하도록 한" -/
  f10 : w.tradableToken = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "범죄수익은닉규제법에 정한 중대범죄에 해당한다" -/
  a1 : w.predicate = some .listed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Confiscable w := by
  have hp : PocaProperty w := ⟨.virtual, hf.f3, fun _ => Or.inr ⟨rfl, hf.f10⟩⟩
  simp [Confiscable, InForce, ObjectOk, PocaObject, hp, MajorCrime, OwnerOk, NexusOk, VictimBar, SpecialExcludes,
    hf.f1, hf.f2, hf.f4, ha.a1, hf.f6, hf.f7, hf.f8, hf.f9]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    asset := some .virtual
    crimeFact := some .convicted
    predicate := some .listed
    link := some .acquired
    sourceCrime := some .other
    owner := some .defendant
    state := some .present
    tradableToken := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2018Do3619
