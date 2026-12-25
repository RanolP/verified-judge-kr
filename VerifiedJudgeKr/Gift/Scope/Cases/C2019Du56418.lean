import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2023-02-23 선고 2019두56418 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-02-23_2019두56418.md` (sha256 `d4e0c9c73925c3cb…`).
문장 대장: `docs/gift2/ledger/2019두56418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2019Du56418

namespace I1

/-!
## 쟁점 2019두56418-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s26] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

**미증명** (other): [공허] 한도 5%(일반공익법인)를 전제하면 원고 교회는 다른 공익법인(오뚜기재단) 출연분만으로도 한도를 넘어, 성실·일반공익법인 주식을 어떻게 합산하든 규칙의 결론이 같다. 다툰 합산 방식(가중치·종류별)은 규칙의 단순 합산 정의에 들어 있어 증명하면 공허하다. 교회가 일반공익법인이라는 전제 자체도 2019두56418-2처럼 쓸 문장이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2019두56418-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s29] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

**미증명** (no_facts): 원고 교회가 성실공익법인등(한도 10%)이 아니라는 쓸 수 있는 문장이 없다. 합계 5.43%라 10%면 한도 안이다. 거래일(2015. 11. 17.) 구 상증세법 제48조 제1항 단서(공포번호 12844)는 5%, 성실공익법인등 10%다. [s15]·[s25]와 원심(2019누41340)은 교회의 지위를 직접 말하지 않는다. 제1심(2017구합74429) 처분의 경위는 오뚜기재단과 밀알재단이 성실공익법인인 것이 밝혀졌다고만 한다. '일반공익법인인 원고들'이라는 제1심 법원의 문장은 원심이 고쳐 써 결론을 뒤집은 소결론에 있고, 그 밖에는 당사자 주장이다. 2026-12-25에 대법원·원심·제1심 전문을 다시 읽었고 교회의 한도를 말하는 다른 법원 문장은 없었다. 가장 가까운 것은 [s47](원고 미술관에 관한 '만약'의 가정문)과 제1심 처분의 경위 바의 '2,000주[0.06%(= 5% - 4.94%)]'(원고 미술관 몫으로 제외했던 주식을 설명한 것이고 교회의 성실 여부를 말하지 않음)다. 기록 전체로는 5%로 보이나 사람이 정한다. 5%를 가정한 증명은 partial에 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "공익법인 등이 내국법인의 주식을 출연받은 경우로서" -/
  f1 : w.grounds = [.publicCharity]
  /-- [s12] 원문: "17,000주(지분율 0.49%)" -/
  f3 : w.contributedBp = 49
  /-- [s12] 원문: "오뚜기재단에 주식회사 오뚜기의 의결권 있는 발행주식(이하 ‘오뚜기 주식’이라 한다) 170,000주(지분율 4.94%)를 출연" -/
  f4 : w.otherCharityBp = 494

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.sincereCharity → Charged w := by
  intro hs
  refine ⟨.publicCharity, by simp [hf.f1], Or.inl ⟨hs, ?_⟩⟩
  rw [hf.f3, hf.f4]
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.publicCharity], contributedBp := 49, otherCharityBp := 494 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두56418-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s48] 원문: "심리한 다음"

**미증명** (court_undetermined): 같은 날 출연의 선후관계를 심리하라며 원고 미술관 부분을 파기환송했다.
-/

end I3

end VJK.Gift.ScopeLedger.Cases.C2019Du56418
