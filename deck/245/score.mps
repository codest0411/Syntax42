<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:00000000-0000-0000-0000-000000000042(syntax42.score)">
  <persistence version="9" />
  <languages>
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
  </languages>
  <imports>
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" implicit="true" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1092119917967" name="jetbrains.mps.baseLanguage.structure.MulExpression" flags="nn" index="17qRlL" />
    </language>
  </registry>
  <node concept="312cEu" id="1001" resolve="Syntax42Score">
    <property role="TrG5h" value="Syntax42Score" />
    <node concept="3clF44" id="1002" role="jbt">
      <property role="TrG5h" value="answer" />
      <node concept="33uBYm" id="1003" role="lGtFl">
        <property role="TrG5h" value="result" />
        <node concept="17qRlL" id="1004" role="33vP2m">
          <node concept="3cmrfG" id="1005" role="3uHU7B">
            <property role="3cmrfH" value="6" />
          </node>
          <node concept="3cmrfG" id="1006" role="3uHU7w">
            <property role="3cmrfH" value="7" />
          </node>
        </node>
      </node>
    </node>
  </node>
</model>
