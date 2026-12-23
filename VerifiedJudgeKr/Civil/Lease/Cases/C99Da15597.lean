import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1999-09-03 선고 99다15597 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1999-09-03_99다15597.md` (sha256 `79b6fafdc72f1380…`).
문장 대장: `docs/lease3/ledger/99다15597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da15597

namespace I1

/-!
## 쟁점 99다15597-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "피고는 위 주민등록 정정 전에 근저당권을 취득한 원고에 대하여 우선변제청구권을 주장할 수 없다고 판단하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 1994. 9. 12. 소외 1로부터 그가 다가구용 단독주택으로 허가받아 건축중인 서울 양천구 (주소 생략) 지상의 지하 1층, 지상 3층 주택 중 원심판결 첨부 별지 목록 기재 부동산(이하 이 사건 부동산이라 한다)에 해당하는 부분을 임차보증금을 38,000,000원으로 정하여 임차한 후" -/
  f1 : w.leased = true
  /-- [s8] 원문: "다가구용 단독주택으로 허가받아 건축중인 서울 양천구 (주소 생략) 지상의 지하 1층, 지상 3층 주택 중" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "임차보증금을 38,000,000원으로 정하여 임차한 후" -/
  f3 : w.deposit = some 38000000
  /-- [s8] 원문: "서울 양천구 (주소 생략) 지상의 지하 1층, 지상 3층 주택" -/
  f4 : w.site = some .seoul
  /-- [s8] 원문: "피고가 1994. 9. 12. 소외 1로부터 그가 다가구용 단독주택으로 허가받아 건축중인 서울 양천구 (주소 생략) 지상의 지하 1층, 지상 3층 주택 중 원심판결 첨부 별지 목록 기재 부동산(이하 이 사건 부동산이라 한다)에 해당하는 부분을 임차보증금을 38,000,000원으로 정하여 임차한 후 같은 해 10. 24.(같은 해 10. 18.의 오기로 보인다.) 그 주소를 건축허가 당시의 주택의 현황대로 ‘서울 양천구 (주소 생략)’으로만 기재하여 주민등록 전입신고를 마치고, 같은 해 11. 1. 임대차계약서상에 확정일자까지 받은 사실" -/
  f5 : w.fixedDate = some 19941101
  /-- [s8] 원문: "소외 2는 같은 날 이에 관하여 원고 명의의 근저당권설정등기를 경료해준 사실" -/
  f6 : w.rival = .secured
  /-- [s8] 원문: "1995. 5. 3. 이를 다세대주택으로 각 층·호마다 구분하여 소유권보존등기를 마친 후, 같은 달 23. 그 중 피고가 임차한 부분에 해당하는 이 사건 부동산[서울 양천구 (주소 생략) 지층 (호수 생략) 48.84㎡]에 관하여 소외 2 명의의 소유권이전등기를 경료하여 주었고, 소외 2는 같은 날 이에 관하여 원고 명의의 근저당권설정등기를 경료해준 사실" -/
  f7 : w.rivalDate = some 19950523

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "피고의 위 주민등록은 원고에 대한 관계에서는 유효한 임대차의 공시 방법이 될 수 없다 할 것이고" -/
  a1 : ∀ d : Nat, d < 19950523 → ¬ w.regPublic d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriDefeated w := by
  exact Or.inr (Or.inr (Or.inl ⟨19950523, hf.f7, ha.a1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 38000000
    site := some .seoul
    fixedDate := some 19941101
    rival := .secured
    rivalDate := some 19950523
    regPublic := fun d => 19950523 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da15597
