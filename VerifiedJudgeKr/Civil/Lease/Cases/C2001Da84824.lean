import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-03-29 선고 2001다84824 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2002-03-29_2001다84824.md` (sha256 `61436b3d64be2033…`).
문장 대장: `docs/lease3/ledger/2001다84824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da84824

namespace I1

/-!
## 쟁점 2001다84824-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s9] 원문: "피고의 위 임차보증금 반환채권 중 700만 원의 범위에서는 원고의 4, 5순위 근저당권에 우선하는 것으로 판단하였으니, 원심에는 주택임대차보호법 제8조, 같은법시행령 제3조에 관한 해석을 그르쳐 판결 결과에 영향을 미친 위법이 있다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: old_decree_survives
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후" -/
  f1 : w.leased = true
  /-- [s7] 원문: "임차보증금 2,000만 원에" -/
  f2 : w.deposit = some 20000000
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후" -/
  f3 : w.delivered = some 19980301
  /-- [s7] 원문: "피고는 1998. 3. 1. 이 사건 부동산 중 2층 전부를 임차보증금 2,000만 원에 임차·입주한 후 같은 달 9. 전입신고를 마친 사실" -/
  f4 : w.registered = some 19980309
  /-- [s7] 원문: "원고는 이 사건 부동산에 관하여 모두 7건의 근저당권을 설정하였는데" -/
  f5 : w.rival = .secured
  /-- [s8] 원문: "4, 5순위 각 근저당권이 설정될 당시인 1990. 2. 9.에 있어서는 어떤 범위에서 소액임차인에게 우선변제권을 인정해 줄 것인가에 관하여 개정법의 위임에 따른 구체적인 요건을 정한 새로운 대통령령이 아직 시행되기 전이었으므로" -/
  f6 : ∃ r : Nat, w.rivalDate = some r ∧ 19900208 ≤ r ∧ r ≤ 19900209

theorem holding (w : World) (hf : Findings w) : SmallBarred w := by
  obtain ⟨r, hr, h1, h2⟩ := hf.f6
  refine Or.inl ⟨hf.f5, r, 20000000, hr, hf.f2, by omega, by omega, ?_⟩
  intro l lim h
  cases l <;> simp [limit] at h <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 20000000
    delivered := some 19980301
    registered := some 19980309
    rival := .secured
    rivalDate := some 19900208 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da84824
