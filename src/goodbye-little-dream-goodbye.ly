% No. 17, piano-conductor score
\version "2.24.3"
\language "nederlands"

#(set-global-staff-size 16)

\paper {
  #(set-paper-size "letter")
  left-margin = 15\mm
  right-margin = 15\mm
  top-margin = 12\mm
  bottom-margin = 12\mm
  ragged-last-bottom = ##t
  bookTitleMarkup = \markup \column {
    \fill-line {
      \large \bold \fromproperty #'header:number
      \fontsize #4 \bold \fromproperty #'header:title
      \transparent \large \bold \fromproperty #'header:number
    }
    \fill-line { \large \bold \fromproperty #'header:subtitle }
    \vspace #1
  }
}

\header {
  title = "Goodbye, Little Dream, Goodbye"
  subtitle = "(Hope)"
  number = "No. 17"
  tagline = ##f
}

\markup \column {
  \line { \italic "Cue:" "MOON: There’s definitely something wrong here." }
  \italic "(MOON and BILLY are hauled off.  Stage clears of everyone but HOPE.)"
}

global = {
  \key f \major
  \time 4/4
}

hope = \fixed c' {
  \tempo "Moderato"
  R1 | R1 | R1 | r2 r4 a,4^\markup \bold "HOPE" \bar "||" \break
  a1~ | a4 a,8 d f4 g | a1~ | a4 r4 r4 a,4 | \break
  a4 a8 a a4 a8 a~ | a4 a,8 d f4 g | a1~ | a4 r4 r4 c8 c | \pageBreak

  c'4 c'8 c'~ c'8 c'4 c'8 | cis'4 cis'~ cis'4. cis'8 |
  d'4 d'8 d'~ d'8 cis'4 d'8 | a2. a8 a | \break
  d'4 d'8 a~ a4. gis8 | a8[ gis] a[ d~] d4. e8 |
  f8 e f4 g4. f8 | e2. a,4 | \break
  \tempo "A tempo"
  a1~ | a4 a,8 d f4 g | a1~ | a4 r4 r4 a,4 | \break
  a8 bes4 a8 c'4 d'8 ees'~ | ees'4 ees'! ees' d'8 cis' |
  d'1~ | d'4 r4 r4 d'8 d' | \pageBreak

  d'4 d'8 d'~ d'4 d' | e4 e2 e4 | c'4 d'8 c' d'4 c' |
  bes2. f8 g | \break
  a4 a a8[ bes] c'[ a~] | a2. cis8 d | gis2 a | f1~ | f2 r2 \bar "|."
}

words = \lyricmode {
  Good -- bye, __ lit -- tle dream, good -- bye, __
  You made my ro -- mance sub -- lime, __ now it’s time to fly. __
  For the stars have fled __ from the heav -- ens, __ the
  moon’s des -- ert -- ed the hill, And the
  sul -- try breeze __ that sang in the trees __ is
  sud -- den -- ly strange -- ly still.
  It’s done, __ lit -- tle dream, it’s done, __
  So bid me a fond fare -- well, __ we both had our fun. __
  Was it Ro -- me -- o __ or Ju -- liet who said when a -- bout to die,
  “Love is not all peach -- es and "cream,”" __
  Lit -- tle dream, good -- bye. __
}

% Violin cue and vibraphone figure in bars 5–7 and 9–11.
vibesFigure = \fixed c' {
  r2 f'2(^\markup \small "Vibes." | e'2 d' |
  cis'2) c'!2( |
}
violinFigure = \fixed c' {
  \tiny a1~_\markup \small "Vln." | a4 a,8[ d] f4 g | \normalsize
  r4 a,8([_\markup \small "Cl." d] f4 g | a2~ a4) r4 |
}

rightHand = \fixed c' {
  % 1–4
  <<
    {
      c''4(^\markup \small "W.W., Pno." d''8[ c''] d''4 c'' |
      bes'2.) f'8([ g'] | a'4 bes'8[ a'] g'4 f' |
      <g e'>1) |
    } \\
    {
      c'2 b4 c' | r4 bes,4 <des f bes>2\arpeggio |
      c'2 d' | r4 e4 <a, cis a>2 |
    } \\
    { s1 | des'1 | s1*2 | }
  >> \breathe

  % 5–12. The small whole notes belong to the violin cue.
  <<
    { \vibesFigure \tuplet 3/2 { b4 c' b } bes4 a) |
      \vibesFigure \tuplet 3/2 { b4 c' b } bes2) | }
    \\
    { \violinFigure \violinFigure }
    \\
    { s1*2 | \tiny a1 | s1*3 | a1 | s1 | }
  >>

  % 13–16
  <<
    {
      \arpeggioParenthesis
      <a f' c''>1\arpeggio(^\markup \small "W.W." |
      <g e' cis''>1\arpeggio | <a f' d''>4\arpeggio a'2 f'4 |
      a'1) |
    } \\
    {
      s1*2 | s4 \arpeggioParenthesis <f d'>2.\arpeggio |
      r4 <e~ c'>4 <e b> <e c'> |
    } \\
    { s1*3 | s2 \tiny r4^\markup \small "Vln." a'4 | }
  >>

  % 17–20
  <f bes d'>2^(^\markup \small "W.W., 8va Vln." <cis e a> |
  <c! fis a>2 <f,! bes, d>) |
  <<
    { f2^( g4 f | \voiceTwo <a, cis e>2.) r4 } \\
    { <bes, d>2. <bes, d>4 | \voiceOne r4^\markup \small "Bells" e'4 a'2 }
  >> |

  % 21–24
  <<
    {
      r2 <f f'>2(^\markup \small "Vibes." | <e e'>2 <d d'> |
      \voiceTwo <cis cis'>2) c'!2_( | \tuplet 3/2 { b4 c' b } bes4 a) |
    } \\
    {
      \tiny a1~_\markup \small "Vln." | a4 a,8[ d] f4 g | \voiceThree a1 | s1 |
    } \\
    { s1*2 | \voiceOne r4 a8([^\markup \small "Fl." d'] f'4 g' | a'2.) r4 | }
  >>

  % 25–28
  <<
    {
      r2 <c c'>2(^\markup \small "Vibes." | <ees ees'>2 <a c'>2) |
      r8 g8([^\markup \small "Fl." d' bes] g'[ d' bes' g'] | d''2.) r4 |
    } \\
    {
      \tiny a8_\markup \small "Vln." bes4 a8 c'4 d' |
      \normalsize ees'2.( \tiny a4 | d'1) \normalsize | s1 |
    } \\
    {
      s1*2 | \voiceTwo r2 <d' bes'>2(_\markup \small "Vibes." |
      \tuplet 3/2 { <c' a'>4 <d' bes'> <c' a'> } <bes g'>2) |
    }
  >>

  % 29–32
  <<
    { <d' d''>1^\markup \small \column { "W.W.," "Vibes." } } \\
    { \arpeggioBracket <c f bes>1\arpeggio }
  >> | <e e'>1 |
  <<
    { <f c'>2(_\markup \small "W.W., Pno., Guit." <f d'>4 <f c'> |
      <des f bes>1)^\markup \small "Vibes., Pno." } \\
    { s1 | r4 <g bes>4 <f des' g' bes'>2\arpeggio }
  >> |

  % 33–37
  <c f a>2_\markup \small "solo Pno." <des g a> |
  <c fis a>2. r4 | <ces ees aes>2 <bes, e! a!> |
  <<
    { r4 cis'8^([^\markup \small "Fl., Vibes." d'] \oneVoice
      <ces' ees' aes'>4 <bes d' g'> | <a c' f'>2~ q8) r8 r4 | } \\
    { <a, c f>2 s2 | s1 | }
  >>
}

% Bass rhythm shared by the two statements beginning in bars 5 and 9.
bassFigure = \fixed c {
  d,4^\markup \small "Guit., Pno." <f a>2 a,4 |
  d4 <f a> a, <f a> | d,4 <d f>2 a,4 |
}

leftHand = \fixed c {
  \clef bass
  % 1–4
  <a f'>2_( <gis f'~>4 <a f'> | <g? f'>1)^\markup \small "15ma Pno., Vibes., Vln." |
  <f f'>2( <d a> | <e g d'>2 <a, e g>) \breathe |

  % 5–12
  <<
    {
      \bassFigure d4 <f a d'> <cis g e'> <a, g cis'> |
      \bassFigure d4 <f a d'> <c g e'> c' |
    } \\
    { d,1~ | d, | d,~ | d,2 \tiny cis,4 a,, \normalsize |
      d,1~ | d, | d,~ | d,2 \tiny c,4 c \normalsize | }
  >>

  % 13–16
  <<
    {
      f,4^\markup \small "Guit., Pno." <f a c'>2\arpeggio f,4 |
      a,4 <g a cis'>2\arpeggio a,4 | d4 <f a d'>2\arpeggio d4 | a1 |
    } \\
    { f,2. s4 | a,2. s4 | d2. s4 | a,4 e e, e | }
  >>

  % 17–20
  bes,2_(^\markup \small "Guit., Pno." a, | d2 g,) |
  aes,2.( aes,4 | a,!2.)^\markup \bold "rit." r4 |

  % 21–24
  <<
    {
      d,4^\markup \small "Guit., Pno." <f a>2 s4 | r4 <f a> r4 <f a> |
      d,4 <f a>2 s4 | r4 <f a> <cis g e'> <a, g cis'> |
    } \\
    {
      d,2._\markup \small { "+Bs." \italic "pizz. delicato" } a,4 |
      d2 a, | d,2. a,4 | d2 cis4 a, |
    }
  >>

  % 25–28
  <<
    {
      <d fis a d'>1_\markup \small "Bs., Pno., Guit." | <fis a c'>1 |
      <g, d bes>1\arpeggio | <d g>1 |
    } \\
    { r4 d,2 d,4~ | d,4 d2 d4 | g,4 d2 d4 | g,2 g,, | }
  >>

  % 29–37
  c,1_\markup \small "Bs." ^\markup \small "Guit., Pno." | <c g bes c'>1 |
  <a c'>2( <gis b>4_\markup \small "Bs." <a c'> | g!1) |
  c2 ees | d2. r4 | <des, des>2 <c, c> |
  f,2^\markup \small "+W.W., Guit." <des aes>4_\markup \small "Bs." <c g> |
  <f c'>2_\markup \small \column { "Vibes., Guit.," "Bs., Pno." }
  <f,, f,>8-> r8 r4_\markup \bold \italic "Applause—segue" |
}

dynamics = {
  s4\mf s2.\< | s4\! s2.\> | s1\! | s2 s2\> |
  s1\p | s1*21 |
  s4 s2.\< | s4\! s2.\> | s1\! | s1*6 |
  s2 s2\< | s2 s8\! s4. |
}

\score {
  \transpose f e <<
    \new Staff \with { midiInstrument = "voice oohs" } {
      \new Voice = "hope" { \global \hope }
    }
    \new Lyrics \lyricsto "hope" { \words }
    \new PianoStaff <<
      \new Staff = "right" { \global \rightHand }
      \new Dynamics { \dynamics }
      \new Staff = "left" { \global \leftHand }
    >>
  >>
  \layout {
    indent = 0
    \context {
      \Score
      barNumberVisibility = #all-bar-numbers-visible
      \override BarNumber.break-visibility = ##(#f #t #t)
    }
  }
  \midi { }
}
