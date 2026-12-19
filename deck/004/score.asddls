@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Syntax42 Score Challenge Analytics'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSyntax42_Score
  with parameters
    p_target  : abap.int4,
    p_celsius : abap.dec(5,2),
    p_op      : abap.char(1)
  as select from zsyntax42_scores as Score
{
  key Score.player_id                                              as PlayerId,
      6 * 7                                                        as Answer42,
      Score.points                                                 as Points,
      case mod( Score.points, 2 )
        when 0 then 'even'
        else 'odd'
      end                                                          as Parity,
      case
        when Score.points < $parameters.p_target then 'higher'
        when Score.points > $parameters.p_target then 'lower'
        else 'correct'
      end                                                          as GuessHint,
      cast( $parameters.p_celsius as abap.fltp ) * 1.8 + 32.0      as Fahrenheit,
      case $parameters.p_op
        when '+' then Score.points + 7
        when '-' then Score.points - 7
        when '*' then Score.points * 7
        else division( Score.points, 7, 2 )
      end                                                          as CalcResult,
      length( Score.label )                                        as LabelLength,
      substring( Score.label, 1, 4 )                               as LabelPrefix,
      min( Score.points )                                          as MinScore,
      max( Score.points )                                          as MaxScore
}
where
  Score.is_active = 'X'
group by
  Score.player_id,
  Score.points,
  Score.label
