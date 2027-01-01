import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2003-06-27 선고 2003도1895 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2003-06-27_2003도1895.md` (sha256 `0d850248a5cddc92…`).
문장 대장: `docs/traffic3/ledger/2003도1895.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2003Do1895

namespace I1

/-!
## 쟁점 2003도1895-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s8] 원문: "이 사건 황색 점선을 위 특례법 제3조 제2항 단서 제2호 소정의 중앙선이 아니라고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: centerline_is_sign, official_marking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 특례법 소정의 중앙선 또는 안전표지" -/
  f1 : w.raised = some [.clause .centerline, .clause .sign]
  /-- [s7] 원문: "이 사건 황색 점선은 공소외 주식회사가 평택, 안성간 고속도로 건설공사 제3공구와 관련하여 340호선 지방도의 확장공사를 위하여 2001. 3. 15.부터 같은 해 7. 15.까지 우회도로를 개설하면서 기존의 도로와 우회도로가 연결되는 부분에 이를 설치한 것으로서 위 황색 점선을 지방경찰청장이 설치하였거나 공소외 주식회사가 지방경찰청장의 위임에 따라 설치하였다고 인정할 증거가 없다" -/
  f2 : ∀ l, l ∈ w.crossedLines → l = .unofficial
  /-- [s10] 원문: "이 사건 황색 점선은 공소외 주식회사가 임의로 설치한 것에 불과할 뿐, 도로교통법 제64조의 규정에 따라 관할경찰서장의 지시에 따라 설치된 것도 아닌 것으로 판단되고" -/
  f3 : ∀ k, k ∈ w.disobeyedSigns → k = .unofficial

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  rcases hg with rfl | rfl
  · have h : ClauseMet w .centerline := hm
    have h2 := hf.f2 _ h.2.1.1
    cases h2
  · have h : ClauseMet w .sign := hm
    obtain ⟨k, hk, hs⟩ := h.2.1
    have h2 := hf.f3 k hk
    subst h2
    exact hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline, .clause .sign]
    crossedLines := [.unofficial]
    disobeyedSigns := [.unofficial] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003도1895-2 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s11] 원문: "이 사건 황색 점선이 위 특례법 제3조 제2항 단서 제1호에서 규정한 안전표지가 아니라고 판단한 조치는 정당한 것으로 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: centerline_is_sign, official_marking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 특례법 소정의 중앙선 또는 안전표지" -/
  f1 : w.raised = some [.clause .centerline, .clause .sign]
  /-- [s7] 원문: "이 사건 황색 점선은 공소외 주식회사가 평택, 안성간 고속도로 건설공사 제3공구와 관련하여 340호선 지방도의 확장공사를 위하여 2001. 3. 15.부터 같은 해 7. 15.까지 우회도로를 개설하면서 기존의 도로와 우회도로가 연결되는 부분에 이를 설치한 것으로서 위 황색 점선을 지방경찰청장이 설치하였거나 공소외 주식회사가 지방경찰청장의 위임에 따라 설치하였다고 인정할 증거가 없다" -/
  f2 : ∀ l, l ∈ w.crossedLines → l = .unofficial
  /-- [s10] 원문: "이 사건 황색 점선은 공소외 주식회사가 임의로 설치한 것에 불과할 뿐, 도로교통법 제64조의 규정에 따라 관할경찰서장의 지시에 따라 설치된 것도 아닌 것으로 판단되고" -/
  f3 : ∀ k, k ∈ w.disobeyedSigns → k = .unofficial

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  rcases hg with rfl | rfl
  · have h : ClauseMet w .centerline := hm
    have h2 := hf.f2 _ h.2.1.1
    cases h2
  · have h : ClauseMet w .sign := hm
    obtain ⟨k, hk, hs⟩ := h.2.1
    have h2 := hf.f3 k hk
    subst h2
    exact hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline, .clause .sign]
    crossedLines := [.unofficial]
    disobeyedSigns := [.unofficial] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C2003Do1895
