import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-03-15 선고 2001다80204 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-03-15_2001다80204.md` (sha256 `37a9faeb058f5c96…`).
문장 대장: `docs/lease3/ledger/2001다80204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da80204

namespace I1

/-!
## 쟁점 2001다80204-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "원고의 위 주민등록은 위 임대차의 공시방법으로서 효력이 없다고 봄이 상당할 것임에도"

**미증명** (no_facts): 법원은 원고의 주민등록이 임대차의 공시방법으로서 효력이 없다고 판단했고(a1), 이는 규칙의 막는 사유(공시 효력 없는 주민등록)에 해당한다. 그러나 PriDefeated의 그 갈래는 상대방의 권리 취득일(w.rivalDate)이 있어야 하는데, 판결문에 피고 근저당권의 설정등기일을 말하는 구절이 없다. 확정일자를 말하는 구절도 없어 ¬ Priority 쪽으로도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 이 사건 주택을 임차하여 인도받고" -/
  f1 : w.leased = true
  /-- [s9] 원문: "전유부분의 면적 및 용도란에 '1층 37.84㎡, 2층 39.87㎡, 단독주택'으로" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "이 사건 주택'이라고 한다)을 임차보증금 18,000,000원에 임차한 사실" -/
  f3 : w.deposit = some 18000000
  /-- [s7] 원문: "원고의 주민등록은 위 임대차계약 이전인 1994. 12. 6.에 이미 '부산 동래구 (주소 생략) (45/5) ○○빌라-◇◇◇'로 전입신고가 마쳐져 있었던 사실" -/
  f4 : w.registered = some 19941206
  /-- [s11] 원문: "원고가 이 사건 주택을 임차하여 인도받고" -/
  f5 : ∃ x : Nat, w.delivered = some x
  /-- [s7] 원문: "이 사건 주택의 근저당권자였던 피고" -/
  f6 : w.rival = .secured
  /-- [s9] 원문: "소재지란에 '부산 동래구 (주소 생략)'" -/
  f7 : w.site = some .metro

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 이 사건 주택을 임차하여 인도받고 주민등록 전입신고를 한 지번 및 동·호수는 이 사건 주택의 지번과는 일치하나, 등기부와 집합건축물관리대장상의 위 주택 동·호수와는 다르므로 원고의 위 주민등록은 위 임대차의 공시방법으로서 효력이 없다고 봄이 상당할 것임에도" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ r : Nat, w.rivalDate = some r → PriDefeated w := by
  intro r hr
  exact Or.inr (Or.inr (Or.inl ⟨r, hr, fun d _ => ha.a1 d⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 18000000
    registered := some 19941206
    delivered := some 19960416
    rival := .secured
    site := some .metro
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨19960416, rfl⟩, rfl, rfl⟩, ⟨fun d h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da80204
