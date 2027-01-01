import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-03-12 선고 2000다24184 (임대차보증금·건물명도)

원문: precedent-kr `민사/대법원/대법원_2002-03-12_2000다24184_24191.md` (sha256 `9654fb374bf25059…`).
문장 대장: `docs/lease3/ledger/2000다24184.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da24184

namespace I1

/-!
## 쟁점 2000다24184-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "이에 주택임대차보호법이 정하고 있는 대항력을 부여할 수는 없다고 할 것인바, 같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: sham_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "임차보증금 180,000,000원, 임차기간은 정함이 없이 임차하기로 하는 임대차계약을 각 체결하면서" -/
  f1 : w.leased = true
  /-- [s10] 원문: "그 판시 미등기의 다가구용 단독주택(이하 '이 사건 건물'이라고 한다)의 3층 119.70㎡를" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "원고들은 1997. 8. 16. 이 사건 건물로 그 주민등록 전입신고를 각 마치고" -/
  f3 : w.registered = some 19970816

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 주택임대차계약은 주택을 주거용으로 사용·수익하기 위한 것이 아니라 기존 채권을 우선변제 받을 목적으로 주택임대차계약의 형식을 빌려 기존 채권을 임대차보증금으로 하기로 하고 주택의 인도와 주민등록을 마침으로써 주택임대차보호법 소정의 대항력을 취득한 것처럼 외관을 만들기 위하여 체결된 것이라 할 것이므로" -/
  a1 : w.sham

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OppDefeated w := by
  exact Or.inl ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19970816
    sham := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da24184
