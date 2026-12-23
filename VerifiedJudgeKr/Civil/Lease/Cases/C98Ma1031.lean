import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-08-24 선고 98마1031 (낙찰허가취소기각)

원문: precedent-kr `민사/대법원/대법원_1998-08-24_98마1031.md` (sha256 `fb671b685151a89c…`).
문장 대장: `docs/lease3/ledger/98마1031.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C98Ma1031

namespace I1

/-!
## 쟁점 98마1031-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s8] 원문: "선순위 근저당권의 소멸로 인하여 낙찰부동산이 대항력 있는 임차권의 부담을 지게 되었음"

**미증명** (no_facts): 판결문에 (1) 목적물이 주택이라는 구절('이 사건 부동산'으로만 적혀 있다), (2) 인도·주민등록을 마친 날, (3) 선순위·후순위 근저당권의 설정등기일이 없다. 선순위 근저당권 → 임차권 → 후순위 근저당권의 순서만 '다음에', '그 후에'로 적혀 있어 refDate(seniorDate)와 EffectiveBefore를 채울 수 없다. 선순위 근저당권이 대금지급기일 전에 말소되어 매각으로 소멸하는 최선순위 권리가 바뀐다는 이 결정의 법리도 규칙에는 seniorDate에 무엇을 넣느냐로만 들어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "임차보증금 50,000,000원의 임차권이 존속하고 있으며" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임차보증금 50,000,000원의 임차권" -/
  f2 : w.deposit = some 50000000
  /-- [s8] 원문: "부동산 입찰절차에서 재항고인이 1998. 3. 5. 낙찰허가결정을 선고받아" -/
  f3 : w.rival = .auctionBuyer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "대항요건을 갖춘 임차보증금 50,000,000원의 임차권" -/
  a1 : Perfected w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 50000000
    rival := .auctionBuyer
    delivered := some 0
    registered := some 0 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨0, 0, 0, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C98Ma1031
