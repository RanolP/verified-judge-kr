import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2018-09-28 선고 2015다254224 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2018-09-28_2015다254224.md` (sha256 `014ff899137f49ab…`).
문장 대장: `docs/lease3/ledger/2015다254224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2015Da254224

namespace I1

/-!
## 쟁점 2015다254224-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "주택임대차의 대항력을 취득하였고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 아파트에 관하여 임대차기간 2009. 3. 23.부터 2011. 3. 22.까지, 임대차보증금 6억 원으로 정하여 임대차계약을 체결하고" -/
  f1 : w.leased = true
  /-- [s11] 원문: "소외 2 소유의 이 사건 아파트에 관하여" -/
  f2 : w.premises = .dwelling
  /-- [s11] 원문: "소외 2 소유의 이 사건 아파트" -/
  f3 : w.lessor = .owner
  /-- [s12] 원문: "임대차보증금을 7억 원으로 증액하기로 하여 임대차계약을 갱신하고" -/
  f4 : w.deposit = some 700000000
  /-- [s11] 원문: "이 사건 아파트를 인도받아 점유하는 한편" -/
  f5 : ∃ x : Nat, w.delivered = some x
  /-- [s13] 원문: "‘2013. 3. 7. 매매’를 원인으로 한 소외 4 명의의 소유권이전등기가 마쳐졌고" -/
  f6 : w.rival = .transferee
  /-- [s13] 원문: "2013. 4. 10. 이 사건 아파트에 관하여 ‘2013. 3. 7. 매매’를 원인으로 한 소외 4 명의의 소유권이전등기가 마쳐졌고" -/
  f7 : w.rivalDate = some 20130410

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "국내거소로 신고함으로써 주택임대차의 대항력을 취득하였고" -/
  a1 : ∃ y : Nat, w.registered = some y

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w := by
  obtain ⟨x, hx⟩ := hf.f5
  obtain ⟨y, hy⟩ := ha.a1
  exact ⟨max x y, x, y, hx, hy, by omega, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 700000000
    delivered := some 20090306
    registered := some 20090310
    rivalDate := some 20130410 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2015Da254224
