import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2017-10-26 선고 2017도8600 (사기[피고인1에대하여인정된죄명:특정경제범죄가중처벌등에관한법률위반(사기)]·개인정보보호법위반·국민체육진흥법위반·사기미수·범죄단체조직(피고인2에대하여인정된죄명:범죄단체가입)·범죄단체활동·범죄수익은닉의규제및처벌등에관한법률위반·전자금융거래법위반·범죄단체가입)

원문: precedent-kr `형사/대법원/대법원_2017-10-26_2017도8600.md` (sha256 `ab3db4bee85f1619…`).
문장 대장: `docs/confisc48/ledger/2017도8600.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2017Do8600

namespace I1

/-!
## 쟁점 2017도8600-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s52] 원문: "각 추징의 대상이 되고, 그 범죄수익이 사기죄의 피해자로부터 취득한 재산에도 해당한다 하여 달리 볼 것은 아니라고 판단하여"

**미증명** (no_facts): 피고인별로 얼마가 귀속됐는지(각 판시 금액이라고만 했다)와 몰수할 수 없는 때라는 구절이 없다. 대상에 들고 피해자로부터 취득했어도 막히지 않는다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "제2호 (가)목, 제8조 제1항, 제10조 제1항에 의하여" -/
  f1 : w.basis = .poca
  /-- [s11] 원문: "해당 범죄사실 부분을 유죄로 인정한 제1심의 판단을 유지하고" -/
  f2 : w.crimeFact = some .convicted
  /-- [s52] 원문: "범죄수익은닉규제법 제2조 제1호, [별표] 제1의 (가)목" -/
  f3 : w.predicate = some .listed
  /-- [s52] 원문: "이 사건 범죄단체활동 범행으로 얻은 범죄수익" -/
  f4 : w.link = some .acquired
  /-- [s52] 원문: "이 사건 범죄단체활동 범행으로 얻은 범죄수익" -/
  f5 : w.sourceCrime = some .organization
  /-- [s25] 원문: "피해자들로부터 자신 또는 공범들의 계좌와 전혀 무관한 제3자 명의의 계좌로 송금받는" -/
  f6 : w.fromVictim = some true
  /-- [s25] 원문: "피해자들로부터 자신 또는 공범들의 계좌와 전혀 무관한 제3자 명의의 계좌로 송금받는" -/
  f7 : w.asset = some .account

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w ∧ ¬ VictimBar w := by
  have hp : PocaProperty w := ⟨_, hf.f7, by simp⟩
  refine ⟨?_, Or.inl hf.f2, ?_⟩
  · simp [ObjectOk, hf.f1, PocaObject, hp, MajorCrime, hf.f3, hf.f4]
  · simp [VictimBar, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    crimeFact := some .convicted
    predicate := some .listed
    link := some .acquired
    sourceCrime := some .organization
    fromVictim := some true
    asset := some .account }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2017Do8600
