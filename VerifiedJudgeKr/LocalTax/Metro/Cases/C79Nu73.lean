import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1979-06-26 선고 79누73 (등록세추징과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-06-26_79누73.md` (sha256 `e8b8294e10cad51d…`).
문장 대장: `docs/metro13/ledger/79누73.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C79Nu73

namespace I1

/-!
## 쟁점 79누73-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s16] 원문: "이는 정당한 법령의 해석과 적법한 사실인정에 따른 옳은 판단이라 할 것이고"

이 판결이 스스로 세운 법리로 증명함: fixed_asset_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 지방세법 제138조 제1항 3호 소정의 등록세 중과세 대상" -/
  f1 : w.basis = .metroCorp
  /-- [s15] 원문: "위 지방세법 제138조 제1항 3호 소정의 등록세 중과세 대상" -/
  f2 : w.tax = .registration
  /-- [s13] 원문: "같은 법 시행령(1976.12.31 령 제8339호 제102조 제2항" -/
  f3 : w.decreeAsOf = some 8339
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f4 : w.eventKind = .establishment
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f5 : w.eventDate = some 19750331
  /-- [s14] 원문: "토목 건축업, 부동산 매매임대업 등을 목적사업으로 1975.3.31 서울시내에서 설립된 법인" -/
  f6 : w.eventPlace = some .seoul
  /-- [s14] 원문: "1977.6.30 이를 준공하는 동시에 원고 명의로 위 토지에 대한 소유권취득등기를 경료한 후" -/
  f7 : w.regDate = some 19770630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고 법인이 직접 그 업무에 사용하기 위하여 취득한 부동산등기에는 해당하지 아니하여" -/
  a1 : ¬ w.ownUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f1
  have hon : ∀ n d, 8339 < n → 19770630 < d → ¬ On w n d := by
    intro n d hn hd h
    rcases h.2 with ⟨t, ht, hle⟩ | ⟨a, ha', hle⟩
    · simp [taxDate, hf.f2, hf.f7] at ht
      subst ht
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd hle)
    · rw [hf.f3] at ha'
      cases ha'
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hn hle)
  have honb : ∀ n d, 8339 < n → 19770630 < d → ¬ OnB w n d := by
    intro n d hn hd h
    rcases h with h | ⟨_, e, he, hle⟩
    · exact hon n d hn hd h
    · rw [hf.f5] at he
      cases he
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (Nat.lt_trans (by decide : 19750331 < 19770630) hd) hle)
  have hreg : ¬ NewRegime w := by
    intro h
    have h2 := h.2
    rw [hf.f2] at h2
    cases h2
  intro hs
  rcases hs with (⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, _, _, h⟩ | ⟨_, _, _, h⟩) | ⟨_, (⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h, _⟩ | ⟨_, _, h⟩)⟩
  · exact hreg h
  · exact hon 11751 19850826 (by decide) (by decide) h
  · exact ha.a1 h
  · exact ha.a1 h
  · exact hreg h
  · exact honb 21498 20090521 (by decide) (by decide) h
  · exact honb 11399 19840406 (by decide) (by decide) h
  · exact ha.a1 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 8339
    eventDate := some 19750331
    eventPlace := some .seoul
    regDate := some 19770630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C79Nu73
