view: syntax42_scores {
  sql_table_name: analytics.syntax42_scores ;;

  parameter: target_score {
    type: number
    default_value: "42"
  }

  dimension: challenge_id {
    primary_key: yes
    type: number
    sql: ${TABLE}.challenge_id ;;
  }

  dimension: factor_a {
    type: number
    sql: ${TABLE}.factor_a ;;
  }

  dimension: factor_b {
    type: number
    sql: ${TABLE}.factor_b ;;
  }

  dimension: product_score {
    type: number
    sql: ${factor_a} * ${factor_b} ;;
  }

  dimension: parity {
    type: string
    sql: CASE WHEN MOD(${product_score}, 2) = 0 THEN 'even' ELSE 'odd' END ;;
  }

  dimension: guess_feedback {
    type: string
    sql: CASE
      WHEN ${product_score} < {% parameter target_score %} THEN 'higher'
      WHEN ${product_score} > {% parameter target_score %} THEN 'lower'
      ELSE 'correct'
    END ;;
  }

  dimension: temp_celsius {
    type: number
    sql: ${TABLE}.temp_celsius ;;
  }

  dimension: temp_fahrenheit {
    type: number
    sql: (${temp_celsius} * 9.0 / 5.0) + 32.0 ;;
  }

  measure: min_score {
    type: min
    sql: ${product_score} ;;
  }

  measure: max_score {
    type: max
    sql: ${product_score} ;;
  }

  measure: total_points {
    type: sum
    sql: ${product_score} ;;
  }
}

explore: syntax42_scores {}
