<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>

<!-- IMPORTAR ETIQUETAS(TAGS) DE STRUTS Y STRUTS DOJO(ETIQUETAS DE JAVA SCRIPT) -->
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="sx" uri="/struts-dojo-tags" %>

<html>
<head>
<meta charset="UTF-8">
<title>formularioAgregarProfesor</title>
</head>
<s:head/>
<sx:head/>
<body>
	<sx:tabbedpanel id="formulario">
		<sx:div label="FORMULARIO AGREGAR NUEVO PROFESOR">
			<s:form action="alta.action" method="post">
				<s:textfield key="nombre" label="NOMBRE" />
				<s:radio name="genero" label="GENERO" 
				list="#{'Femenino':'FEMENINO','Masculino':'MASCULINO'}" />
				<s:select name="ciudad" label="CIUDAD" list="#{'Puebla':'PUEBLA',
				'Tlaxcala':'TLAXCALA','Hidalgo':'HIDALGO','Morelos':'MORELOS'}" 
				headerKey="1" headerValue="Selecciona Ciudad" />
				<s:password key="clave" label="CLAVE" />
				<s:textarea name="descripcion" label="DESCRIPCION" />				
				<s:submit value="Aceptar" />
			</s:form>
		</sx:div>
	</sx:tabbedpanel>
</body>
</html>
