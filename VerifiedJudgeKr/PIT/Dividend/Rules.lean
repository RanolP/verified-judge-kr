import VerifiedJudgeKr.Basic

/-!
# 배당소득과 의제배당 (소득세법 제17조, 구 소득세법 제18조·제26조): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/pit17/rules.json`의 `statutes`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
3. **법령 규칙**(`def`·`inductive`): 조문을 옮긴 명제. 판례에서 온 것은 `[법리]`로 표시한다.

사람 검토 전이다.
-/

namespace VJK.PIT.Dividend

/-- 의제배당 사유가 되는 사건. -/
inductive Event
  | reduction       -- 주식 소각·자본 감소·퇴사·탈퇴·출자 감소
  | capitalization  -- 잉여금의 자본·출자 전입
  | liquidation     -- 해산에 따른 잔여재산 분배
  | merger          -- 합병
  | division        -- 분할·분할합병
  deriving Repr, DecidableEq

/-- 자본에 전입한 금액의 재원. -/
inductive Source
  | earnedReserve   -- 이익준비금·이익잉여금 등 사내유보 이익
  | transferGain    -- 자산(주식) 양도차익을 잉여금으로 계상한 것
  | capitalReserve  -- 상법상 자본준비금(주식발행초과금 등)
  | revaluation     -- 자산재평가법의 재평가적립금(토지 재평가차액 제외)
  | treasuryGainEarly   -- 자기주식 소각익을 소각일부터 2년 안에 전입
  | mergerValuationGain -- 대통령령이 정하는 합병·분할 평가차익 등
  | landRevaluation     -- 재평가적립금 중 토지 재평가차액(자산재평가법 제13조 제1항 제1호)
  | revaluationUnspecified -- 재평가적립금인데 토지 재평가차액분인지 말하지 않았다
  deriving Repr, DecidableEq

/-- 소득을 준 쪽. 한 소득에 하나만 해당한다. -/
inductive Payer
  | domesticCorp
  | foreignCorp
  | partnershipShare   -- 조합에서 탈퇴하며 지분의 계산으로 받았다
  deriving Repr, DecidableEq

structure World where
  date : Option Date            -- 사유가 생긴 날
  incomeYear : Option Nat       -- 귀속연도(날짜가 없을 때)
  oldSection26 : Bool           -- 판결이 적용 조문을 구 소득세법 제26조(1994년까지)로 적었다
  holder : Bool                 -- 그 법인의 주주·출자자다
  holderIsCorp : Bool           -- 주주가 법인이다
  foreignHolder : Bool          -- 주주가 비거주 외국법인이다
  payer : Option Payer
  event : Option Event
  soldToIssuer : Bool           -- 외형은 발행법인에 대한 주식 매도다
  received : Option Won         -- 취득한 금전·재산의 가액
  cost : Option Won             -- 취득에 소요된 금액
  stockReceived : Bool          -- 대가로 주식을 받았다
  source : Option Source        -- 자본전입의 재원
  bonusShares : Bool            -- 자본전입으로 무상주를 취득했다
  treasuryHeld : Bool           -- 법인이 자기주식을 보유했다
  allotted : Option Nat         -- 배정받은 주식 수
  proRata : Option Nat          -- 소유비율대로였다면 받았을 주식 수
  overProRata : Bool            -- 소유비율을 넘게 배정받았다
  bonusSource : Option Source   -- 문제 된 무상주의 재원
  bonusBeforeLandClause : Bool  -- 그 무상주는 토지 재평가차액 과세 괄호 시행 전에 취득했다
  purchaseTotal : Option Won    -- 분할법인 주식을 사는 데 쓴 총액
  equityRatio : Option Nat      -- 분할등기일 현재 자기자본 감소비율(10만분율)
  costUsed : Option Won         -- 처분이 취득가액으로 쓴 금액
  attributionSpecial : Option Bool   -- 귀속된 사외유출 소득을 배당으로 추인하지 않을 특별한 사정이 인정되었다(2003두1059의 유보). 목표의 가정으로 드러낸다
  specialCurrencyRule : Option Bool  -- 그 소득의 산정 통화에 관해 조약이나 국내법에 특별한 규정이 있다(2000두3924의 유보). 목표의 가정으로 드러낸다
  -- 평가적 원시 술어
  partOfReduction : Prop        -- [평가] 그 매도가 주식소각 방법에 의한 자본감소절차의 일환이다
  gain : Prop                   -- [평가] 주주에게 취득가액을 넘는 이득이 있다(금액 인정 없이)
  attributed : Prop             -- [평가] 법인에서 유출된 소득이 출자자에게 귀속되었다
  bonusExcludedThen : Prop      -- [평가] 그 무상주는 취득 당시에 의제배당의 대상에서 제외되었다
  revaluationNonLand : Prop     -- [평가] 재원을 가르지 않고 말한 그 적립금은 토지 재평가차액분이 아니다
  bonusBefore1991 : Prop        -- [평가] 앞서 전입한 문제의 무상주는 1991. 1. 1. 전에 전입이 결정되었다

def World.base : World :=
  { date := none, incomeYear := none, oldSection26 := false, holder := false, holderIsCorp := false,
    foreignHolder := false, payer := none, event := none, soldToIssuer := false, received := none,
    cost := none, stockReceived := false, source := none, bonusShares := false, treasuryHeld := false,
    allotted := none, proRata := none, overProRata := false, bonusSource := none,
    bonusBeforeLandClause := false, purchaseTotal := none,
    equityRatio := none, costUsed := none, attributionSpecial := none, specialCurrencyRule := none, partOfReduction := False, gain := False, attributed := False,
    bonusExcludedThen := False, revaluationNonLand := False, bonusBefore1991 := False }

/-- 사유가 `d` 전이다. 날짜가 없으면 귀속연도 전체가 `d` 전이어야 한다. -/
def Before (w : World) (d : Date) : Prop :=
  (∃ x, w.date = some x ∧ x < d) ∨ (∃ y, w.incomeYear = some y ∧ y * 10000 + 1231 < d)

/-- 사유가 `d` 이후다. -/
def Since (w : World) (d : Date) : Prop :=
  (∃ x, w.date = some x ∧ d ≤ x) ∨ (∃ y, w.incomeYear = some y ∧ d ≤ y * 10000 + 101)

/-- 취득한 가액이 소요 금액을 넘는다(소득세법 제17조 제2항 제1호·제3호·제4호·제6호, 구 제26조 제1항). -/
def Excess (w : World) : Prop :=
  (∃ r c, w.received = some r ∧ w.cost = some c ∧ c < r) ∨ w.gain

/-- 주식 소각·자본 감소. [법리] 발행법인에 대한 매도라도 자본감소절차의 일환이면 소각·환급이다(2001두6227). -/
def Cancellation (w : World) : Prop :=
  w.event = some .reduction ∨ (w.soldToIssuer = true ∧ w.partOfReduction)

/-- 자본전입하면 의제배당이 되는 재원. 구 제26조 제1항 제2호(법률 제2705호 이후 각 판), 제17조 제2항 제2호 본문과
    단서의 제외에서 다시 빠지는 것: 자기주식 소각익의 2년 내 전입(법률 제4803호, 1996. 1. 1.~), 합병·분할 평가차익 등과
    토지 재평가차액(법률 제5580호, 1999. 1. 1.~). 평가차익 갈래는 그 재원을 비과세 자본준비금에서 빼는 문언이
    없어진 2010. 1. 1.(법률 제9897호) 전까지다. 자기주식 소각익의 2년 내 전입은 2012년부터 시행령 제27조
    제4항이 같은 요건을 정한다. 그 밖의 뒤 개정(과세를 넓히는 것)은 옮기지 않았다.
    `transferGain`은 [법리] 잉여금은 세무조정 전 기업회계상의 잉여금이다(2026두30733). -/
def AlwaysTaxable (w : World) (s : Source) : Prop :=
  s = .earnedReserve ∨ s = .transferGain ∨ (s = .treasuryGainEarly ∧ Since w 19960101) ∨
    (s = .mergerValuationGain ∧ Since w 19990101 ∧ Before w 20100101) ∨
    (s = .landRevaluation ∧ Since w 19990101)

/-- 자기주식 몫의 초과 배정. -/
def OverAllotted (w : World) : Prop :=
  (∃ a p, w.allotted = some a ∧ w.proRata = some p ∧ p < a) ∨ w.overProRata = true

/-- 의제배당(소득세법 제17조 제2항, 구 제26조 제1항). 1975. 1. 1. 이후 사유를 전제한다. -/
inductive DeemedDividend (w : World) : Prop
  /-- 제1호: 소각·감자. -/
  | reduction : w.holder = true → Cancellation w → Excess w → DeemedDividend w
  /-- 제2호 본문: 잉여금 자본전입. -/
  | capitalization (s : Source) : w.holder = true → w.event = some .capitalization → w.source = some s →
      AlwaysTaxable w s → w.bonusShares = true → DeemedDividend w
  /-- 제3호·제4호·제6호: 해산·합병·분할. -/
  | exchange : w.holder = true → (w.event = some .liquidation ∨ w.event = some .merger ∨ w.event = some .division) →
      Excess w → DeemedDividend w
  /-- 제5호(1991. 1. 1. 이후, 법률 제4281호): 제2호 단서의 재원을 전입할 때 자기주식 몫을 다른 주주가 배정받음.
      [법리 treasury_restricted] 배정하지 못한 까닭이 상법의 자기주식취득 제한이어도 같다(2003두7224, 2005두8924).
      2002년부터의 문언("지분비율이 증가한 경우")도 같은 요건으로 옮겼다.
      단서의 재원은 자본준비금과 재평가적립금이다. 토지 재평가차액은 1999. 1. 1. 전에만 단서 안이다(뒤에는 본문
      과세라 `capitalization`이 받는다). 토지분인지 말하지 않은 적립금은 어느 쪽이든 의제배당이라 날짜를 보지 않는다. -/
  | treasury (s : Source) : w.holder = true → w.event = some .capitalization → w.treasuryHeld = true →
      w.source = some s →
      (s = .capitalReserve ∨ s = .revaluation ∨ s = .revaluationUnspecified ∨
        (s = .landRevaluation ∧ Before w 19990101)) →
      OverAllotted w → Since w 19910101 →
      DeemedDividend w

/-- 배당소득에 해당한다(제17조 제1항, 구 제18조 제1항). 법인이 준 소득이어야 한다.
    [법리] 조합 탈퇴 지분계산으로 얻은 소득은 배당소득이 아니다(2012두8977).
    [법리 attribution] 출자자에게 확정적으로 귀속시킨 사외유출 법인 소득은 결의·배당가능이익·출자비율과 무관하게 배당이다.
    특별한 사정(`attributionSpecial`)이 있으면 그렇지 않다(2003두1059, 2018두128).
    충분조건만 옮겼다. 법인으로 보는 단체의 분배금, 인정배당, 투자신탁 분배금, 수익분배 성격의 유사 소득
    갈래가 없으므로 `¬ Dividend`는 목표로 쓰지 않는다. -/
def Dividend (w : World) : Prop :=
  (w.payer = some .domesticCorp ∨ w.payer = some .foreignCorp) ∧
    (DeemedDividend w ∨ (w.holder = true ∧ w.attributed ∧ w.attributionSpecial ≠ some true))

/-- 그 무상주의 전입에 자기주식 초과배정 의제배당(법률 제4281호 부칙 제6조 제1항: 1991. 1. 1. 이후 전입 결정분)이
    걸리지 않는다. `date`는 문제 된 사유의 날이고 전입은 그날보다 늦을 수 없으므로 사유가 1991년 전이면 충분하다.
    뒤 시기의 사유(합병·감자 등)에서 다루는 무상주는 전입 결정일 칸이 없어 `bonusBefore1991` 판단으로 받는다.
    문제 된 사유가 전입 자체이고 날짜나 귀속연도가 있으면 그것이 곧 전입의 때라 이 판단을 보지 않는다. 둘 다 없으면
    전입의 때를 모르므로 판단을 본다. 그래서 초과배정 사실만으로는 '제외'도 그 부정도 서지 않는다. -/
def OutsideTreasuryRule (w : World) : Prop :=
  Before w 19910101 ∨
    ((w.event ≠ some .capitalization ∨ (w.date = none ∧ w.incomeYear = none)) ∧ w.bonusBefore1991) ∨
    ¬ (w.treasuryHeld = true ∧ OverAllotted w)

/-- 무상주 액면가액이 '소요된 금액'에 들지 않는다.
    [법리 actual_outlay] 재평가적립금 전입 무상주(90누2154, 92누4116). [법리 actual_outlay_capital] 자본준비금 전입 무상주(92누4116). 토지 재평가차액 적립금 전입 무상주도 토지분 괄호
    시행(법률 제5580호, 1999. 1. 1. 이후 전입분부터) 전에 취득해 그때 의제배당에서 제외됐으면 같다(2007두10211,
    소득세법 시행령 제27조 제2항). 괄호 시행 전이라도 1975~1979년 전입분처럼 그때 과세 대상인 것이 있어 '그때
    제외'를 따로 요구한다. 토지분이 아닌 재평가적립금은 1999년 뒤에도 괄호 밖이라 날짜를 보지 않는다. 토지분인지
    말하지 않은 적립금은 괄호가 생기기 전(1999. 1. 1. 전)이거나 토지분이 아니라는 판단이 있어야 한다.
    자본준비금·재평가적립금 갈래는 무상주를 취득한 때를 보지 않는다(판결들이 따지지 않았다). 1975~1979년 전입분과
    1991~1994년 비지정 법인의 전입분이 과세였던 것은 담지 않았다.
    자기주식 보유 법인의 초과배정분은 1991. 1. 1. 이후 전입 결정분부터 의제배당이라(법률 제4281호 부칙 제6조 제1항,
    구 제26조 제1항 제5호, 제17조 제2항 제5호) 자본준비금·재평가적립금 갈래는 `OutsideTreasuryRule`이어야 한다.
    토지 재평가차액 갈래에는 이 조건을 붙이지 않았다. 날짜 인정이 없는 2007두10211-1의 증명이 내려가기 때문이며,
    그 갈래에서는 '제외'와 의제배당이 함께 설 수 있다. -/
def BonusExcluded (w : World) : Prop :=
  (w.bonusSource = some .capitalReserve ∧ OutsideTreasuryRule w) ∨
    ((w.bonusSource = some .revaluation ∨
        (w.bonusSource = some .revaluationUnspecified ∧ (Before w 19990101 ∨ w.revaluationNonLand))) ∧
      OutsideTreasuryRule w) ∨
    (w.bonusSource = some .landRevaluation ∧ w.bonusBeforeLandClause = true ∧ w.bonusExcludedThen)

/-- [법리] 이익준비금 전입 무상주는 그 자본전입이 당시의 의제배당(제2호 본문)이라 이미 과세대상이 되었으므로
    액면가액이 취득가액에 든다(92누4116). `w.event`는 지금 문제 된 사건(합병 등)이므로, 앞선 자본전입은 사건을
    바꿔 끼워 판정한다. -/
def BonusIncluded (w : World) : Prop :=
  w.bonusSource = some .earnedReserve ∧
    DeemedDividend { w with event := some .capitalization, source := w.bonusSource }

/-- 합병으로 받은 주식은 액면가액으로 평가한다. 소득세법 시행령 제27조 제1항 제1호(대통령령 제14467호,
    1996. 1. 1.~1998. 12. 31.), 구 시행령 제50조 제1항 제1호(대통령령 제7458호~제14447호 판 문언 동일, 1994년까지). -/
def ParValued (w : World) : Prop :=
  w.event = some .merger ∧ w.stockReceived = true ∧
    ((Since w 19960101 ∧ Before w 19990101) ∨ (w.oldSection26 = true ∧ Before w 19960101))

/-- 법인 주주가 소각 대가로 받은 주식은 취득 당시 시가로 평가한다. 법인세법 시행령 제14조 제1항 제1호 다목
    (1999. 1. 1.~2006. 2. 8.). 끝 경계는 2006두3711의 "개정되기 전의 것" 표기를 따른 것이다. 제19328호(2006. 2. 9.)
    판의 제14조 문언은 앞 판과 같아, 그 뒤에도 같을 수 있으나 넓히지 않았다. -/
def MarketValued (w : World) : Prop :=
  w.holderIsCorp = true ∧ w.event = some .reduction ∧ w.stockReceived = true ∧
    Since w 19990101 ∧ Before w 20060209

/-- [법리] 인적분할의 취득가액은 총 취득금액에 분할등기일의 자기자본 감소비율을 곱한 것이다(2026두31230).
    원 미만은 버린다(가정). 처분이 쓴 금액이 그 값과 같음을 말한다. -/
def CostUpheld (w : World) : Prop :=
  w.event = some .division ∧
    ∃ t r c, w.purchaseTotal = some t ∧ w.equityRatio = some r ∧ w.costUsed = some c ∧ c = t * r / 100000

/-! ## 2027-01에 더한 규칙 -/

/-- [법리] 탈퇴한 조합원이 탈퇴 당시 지분의 계산으로 얻는 소득은 구 소득세법 제17조 제1항 제3호, 제7호(수익분배 성격의
    유사 소득), 제2항 제1호의 배당소득이 아니다. 조합의 소득은 조합원 각자에게 곧바로 귀속되어 조합체로부터 수익분배를
    받는다고 할 수 없기 때문이다(2012두8977 s13·s14, 2013두21038 s17·s18, 같은 날 선고).
    두 판결은 구 소득세법(법률 제7837호 전)에 관한 것이다. 출자공동사업자의 손익분배액을 배당소득에 넣은 제17조 제1항
    제6호의3(법률 제8144호, 2007. 1. 1. 시행) 전의 탈퇴로 한정한다. -/
def PartnershipExitIncome (w : World) : Prop :=
  w.payer = some .partnershipShare ∧ Before w 20070101

/-- 조합 탈퇴 소득이면 이 파일의 배당소득이 아니다. -/
theorem not_dividend_of_partnership (w : World) (h : PartnershipExitIncome w) : ¬ Dividend w := by
  rintro ⟨hp | hp, _⟩ <;> rw [h.1] at hp <;> cases hp

/-- [법리] 과세권의 행사는 원칙적으로 자국 통화를 기준으로 하므로, 비거주자인 외국법인의 국내원천소득인 의제배당소득금액은
    조약이나 국내법에 특별한 규정(`specialCurrencyRule`)이 없는 한 원화를 기준으로 산정한다([법리 krw] 2000두3924 s7). 국제조세조정에관한법률 제17조가
    시행된 1997. 1. 1. 전의 사유로 한정한다(같은 판결 s9). 판결이 든 조문이 제17조 제2항 제1호(소각·감자)뿐이라
    해산·합병에는 쓰지 않는다. -/
def KrwBasis (w : World) : Prop :=
  w.foreignHolder = true ∧
    w.event = some .reduction ∧ Before w 19970101 ∧ w.specialCurrencyRule ≠ some true

/-- 반례 시험: 2007년 이후의 탈퇴, 법인이 준 소득에는 조합 규칙이 서지 않는다. -/
example : ¬ PartnershipExitIncome { World.base with payer := some .partnershipShare, date := some 20070101 } := by
  rintro ⟨_, ⟨x, hx, h⟩ | ⟨y, hy, _⟩⟩
  · cases hx; exact absurd h (by decide)
  · cases hy
example : ¬ PartnershipExitIncome { World.base with payer := some .domesticCorp, date := some 20040101 } := by
  simp [PartnershipExitIncome]
/-- 반례 시험: 거주자 주주나 1997년의 사유에는 원화 규칙이 서지 않는다. -/
example : ¬ KrwBasis { World.base with event := some .reduction, incomeYear := some 1995 } := by
  simp [KrwBasis, World.base]
example : ¬ KrwBasis { World.base with foreignHolder := true, event := some .reduction, incomeYear := some 1997 } := by
  rintro ⟨_, _, ⟨x, hx, _⟩ | ⟨y, hy, h⟩, _⟩
  · cases hx
  · cases hy; exact absurd h (by decide)
example (w : World) (h : w.specialCurrencyRule = some true) : ¬ KrwBasis w := fun p => p.2.2.2 h
example : ¬ Dividend { World.base with payer := some .domesticCorp, holder := true, attributed := True, attributionSpecial := some true } := by
  rintro ⟨_, h | ⟨_, _, h⟩⟩
  · cases h <;> simp_all [World.base, Cancellation]
  · exact h rfl

end VJK.PIT.Dividend
