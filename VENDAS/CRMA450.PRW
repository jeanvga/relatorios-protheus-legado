#INCLUDE "PROTHEUS.CH"
#INCLUDE "CRMA450.CH"

 //------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA450

Rotina que faz a chamada para o relatorio de oportunidades X processos de venda  

@sample	CRMA450()

@return	Nenhum

@author	Thiago Tavares
@since		10/04/2014
@version	P12
/*/
//------------------------------------------------------------------------------
User Function CRMA450()

ProcRegua( 0 ) 
IncProc( STR0001 )	// "Só um momento, localizando as oportunidades e os processos de venda..." 

U_FATR060( .T. )     // Relatorio de Oportunidades x Processos de Venda

Return Nil



//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

MenuDef - Operações que serão utilizadas pela aplicação

@return   	aRotina - Array das operações

@author		Vendas CRM
@since		15/05/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()

Private aRotina := FWLoadMenuDef( "U_FATR060" )

Return( aRotina )
